const MAX_FIELD_LENGTH = 6000;

const fieldMap = {
  readerName: "reader_name",
  readerEmail: "reader_email",
  bookRead: "book_read",
  amountRead: "amount_read",
  clarity: "clarity",
  pace: "pace",
  confusion: "confusion",
  clearKeepers: "clear_keepers",
  needsMore: "needs_more",
  sequence: "sequence_notes",
  toneNotes: "tone_notes",
  otherNotes: "other_notes",
  markdownBackup: "markdown_backup"
};

function json(body, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: {
      "Content-Type": "application/json; charset=utf-8",
      "Cache-Control": "no-store"
    }
  });
}

function cleanText(value, maxLength = MAX_FIELD_LENGTH) {
  if (typeof value !== "string") {
    return "";
  }
  return value.trim().slice(0, maxLength);
}

function rowFromPayload(payload, request) {
  const now = new Date().toISOString();
  const id = crypto.randomUUID();
  const row = {
    id,
    created_at: now,
    quote_permission: payload.quotePermission === true ? 1 : 0,
    user_agent: cleanText(request.headers.get("User-Agent") || "", 500)
  };

  for (const [payloadKey, column] of Object.entries(fieldMap)) {
    row[column] = cleanText(payload[payloadKey]);
  }

  return row;
}

function validate(row, payload) {
  if (cleanText(payload.website)) {
    return "Submission rejected.";
  }

  if (!row.book_read) {
    return "Please choose the book or draft you read.";
  }

  if (!row.confusion && !row.clear_keepers && !row.needs_more && !row.sequence_notes && !row.tone_notes && !row.other_notes) {
    return "Please include at least one feedback note.";
  }

  return "";
}

export async function onRequestPost(context) {
  const { request, env } = context;

  if (!env.OBM_FEEDBACK_DB) {
    return json({ ok: false, error: "Feedback database is not configured." }, 503);
  }

  let payload;
  try {
    payload = await request.json();
  } catch (error) {
    return json({ ok: false, error: "Invalid feedback payload." }, 400);
  }

  const row = rowFromPayload(payload, request);
  const validationError = validate(row, payload);
  if (validationError) {
    return json({ ok: false, error: validationError }, 400);
  }

  await env.OBM_FEEDBACK_DB.prepare(`
    INSERT INTO feedback (
      id,
      created_at,
      reader_name,
      reader_email,
      book_read,
      amount_read,
      clarity,
      pace,
      confusion,
      clear_keepers,
      needs_more,
      sequence_notes,
      tone_notes,
      other_notes,
      quote_permission,
      markdown_backup,
      user_agent
    ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
  `).bind(
    row.id,
    row.created_at,
    row.reader_name,
    row.reader_email,
    row.book_read,
    row.amount_read,
    row.clarity,
    row.pace,
    row.confusion,
    row.clear_keepers,
    row.needs_more,
    row.sequence_notes,
    row.tone_notes,
    row.other_notes,
    row.quote_permission,
    row.markdown_backup,
    row.user_agent
  ).run();

  return json({ ok: true, id: row.id });
}

export async function onRequest(context) {
  if (context.request.method === "OPTIONS") {
    return new Response(null, {
      status: 204,
      headers: {
        "Allow": "POST, OPTIONS",
        "Access-Control-Allow-Methods": "POST, OPTIONS",
        "Access-Control-Allow-Headers": "Content-Type"
      }
    });
  }

  return json({ ok: false, error: "Use POST to submit feedback." }, 405);
}
