Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 35CEB606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 13:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gsXKZO8T
Received: by kanga.kvack.org (Postfix)
	id 457DB6B05B3; Sun, 20 Dec 2026 08:44:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 408196B05B4; Sun, 20 Dec 2026 08:44:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2F75D6B05B5; Sun, 20 Dec 2026 08:44:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0F9B46B05B3
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 08:44:13 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C9B9A1210EC
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:44:10 +0000 (UTC)
X-FDA: 85564480260.07.ADD67C1
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by imf23.hostedemail.com (Postfix) with ESMTP id 11A1014000E
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 13:44:08 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gsXKZO8T;
	spf=pass (imf23.hostedemail.com: domain of 3ptsnawYKCF0BGD89MBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--glider.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3ptsnawYKCF0BGD89MBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--glider.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797774249;
	b=HtGLf1Cd+da5jg7JtSKhM0d52deSrgY5bTMz9zVCqvVHEMo9K34m1G6qnaIfnFgSa6OkqM
	ImdZ/HW2wTf/8hNgqMrnaR5Hz2sQPGs/GI5P2mAgJtgLXuI5m2hf4sEBuhy6RBLHbo8t2A
	blBVOfS26zvckbdjAGW+ColI8bVtUUs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797774249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
	b=WFBIDy7bUezyBrBufI9JcMBSc1XESjceQZA0N2/G+3PRu+eHjeJ+mbQ/g6AEzPRz8kPE+1
	KAu/5xeiQSwZwn7wZmOG2MZhbMM7c0TDjBAIL+IpmlkO3Kt7/pHJ48kIvN7Q87KU/97Gj0
	K5hy8CT/a6SO3mgubIF8yntNbee57+Q=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=gsXKZO8T;
	spf=pass (imf23.hostedemail.com: domain of 3ptsnawYKCF0BGD89MBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--glider.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3ptsnawYKCF0BGD89MBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--glider.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c59aaf4f37eso34762266b.3
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797774247; x=1798379047; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
        b=gsXKZO8TN3e0L0hB1Yv8cHSLM1qW0mvG2CX7JlSWhIiQE9Ua7uHYF82Kk3ZuQSGbTV
         M/NLbsdLlFaBOEBWnYnQr45W/GYOjQGjc6OCER/ABvxVIVf/cMacc9C6stTJNyG4fgXd
         6961crHPvssETD47eVzejJcf+MMXvML5SU+FQIwImRk+IN3o5aajKntPAGAFGIzxrbFO
         F7szBgW6rczhiYo5GGoDBxNyppVdQ9Ptlt0dw+Xd+mUb957tCuJUVjP5+HdKsuFWM++F
         XMNK/PlLBkzWS1ON9K3lUOtQsiQgoZrKHdJULXVxLapFrmvljIWIVxybj6cSrTWKiB27
         q1sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797774247; x=1798379047;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPzaaLIbbqfKst/IBV/dS3tenEIJhkfZ7GixJCCxZeo=;
        b=Z7FKiWfCXto6BYnBEXKFogmo976XARYM0W5jhRadoqh/KAIhuzzHJyhrmIosB1YdKd
         6qK53ZvM0WKWxvAR9gll4D90eQV189tng2o7ix1hxvtaXBxCr3H21D8gKQ9lzzVoSwmK
         OdNJCha3KJ6FYKZw0CEOl7lvXVb/Zr19HU8c/bBA3vzPsls73wVUFVL3FApojp8syT2L
         RlK1CORbccahlk3ZTsH2d6jIvRLrrJVMqbz9Jbwv/6f0YGDlU2HjjzgFwFY5o+2k31jb
         L5IBa6Uc6skUETwsFhtKRIf+NL3F174os23vyD7aQt2UD50PkN/3MC1kDReh/ZdBJUPO
         f97g==
X-Forwarded-Encrypted: i=1; AL+hErH8c2h2ZDbOTsUYEWDfrZTd1nifkz6yVX+Cb6RAUuzTJXSsyw+YwCaPu+WOolUnGNazHA3x+kX0Dg==@kvack.org
X-Gm-Message-State: AB4q+uELhfWuYJhlWLB2yQeyN/m3fj9nDbglMKBYF8NVyXNMYxveblcN
	PK1/zNACNXBxvi+jyNlj1zJQNa7mCXs4+t/zgkW/N7Kmi6QItEKQ0gKF/zTPZkg+Aib0j/5/TN6
	aUm1jXA==
X-Received: from ejchj20.prod.google.com ([2002:a17:906:9fd4:b0:c59:b900:8c67])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:962a:b0:c55:4409:71cc
 with SMTP id a640c23a62f3a-c599c68f1eemr222421866b.24.1797774246987; Sun, 20
 Dec 2026 05:44:06 -0800 (PST)
Date: Sun, 20 Dec 2026 13:44:02 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261220134402.1021531-1-glider@google.com>
Subject: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
From: Alexander Potapenko <glider@google.com>
To: "Liam R . Howlett" <liam@infradead.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Alice Ryhl <aliceryhl@google.com>, Andrew Ballance <andrewjballance@gmail.com>, 
	maple-tree@lists.infradead.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Alexander Potapenko <glider@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 11A1014000E
X-Rspam-User:
X-Stat-Signature: sxydbb3k4hptdipmhjbynpdzqg1wx4uh
X-Spam-Status: No, score=-31.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797774248-933357
X-HE-Meta: U2FsdGVkX1+G4tOhMmCebcBtj1KpSIloz/74g0L7UXV8DbRzrKUELmoWZxONJTv4kRtIZXyLsiJeOpB5+eb27+LB7xBJcY5wThdU97tUsKpi0+pdDi0p9soVLhR9YdwlEEWToq8vLqrtTLMZYkKqkTnZUdk3r/B2w2SpBoTB4DN3QZUUCROL/+qe9Mcmo+SpSKf+xJS09qKDVYiBF5DgUKJlhrjOlsuz8q1iZO1Rgz/DMpS28PAk6aSG+jeU8AdO7WHcjgyRYF8I/i/npJDGjzeB4HSr6mjX3AjSWc7Fp4pDu5E237JSEfvslFIaLS+0xzWHEiiEPlMt88zJA764d5aqj+6P1Lhg1KO5+ZIG/+y2DmG7upk/gL5t3TNFkwJ439ojsy6TH2i2WsYNThhZycLF6pj3YAm+i6Fc1fmxJ2XILvXvZVYIonz58s3IivloOR7q+Rj/eMLVm6vtok7jTBhkyvQt/A2cmea9nMuJKONuovu6wqtSF4L7RetXnXLlRk/iHe5kRgTO5MupUoGArfZdLfdENBVBNuFrQkzq8pdHjwXlkMjlHRgTBlTZOC+A+20eF4kyaWTXMI673Mz5kCjs4Zmuo3dpaLl9qByLYH4pfpkvpgUqSX3BhXv29ImZSgnQkJD+WRaL2IAC+0xHad238+DBUh5ciERjGLXNzcWMYQU5eYbPaGI1iexnW8xI66jPAgdyxpxPAatMa7ndW4VH9D065087WmN7IuK0JRDno74b/qUQMWJW0oCQWlpxxh5fUnlNJARy+8FSlY3IzxBNjWZvxoeV46DnaakSXN6yIkRP8+aEoQn6CS2tA3HUXIJxYYs5MTaywcTlGCAfH7rrs0khpL6Qzq4ryd2zYnLv4tB9PPJpza7PWsCp6oLOpM5YkEyAHdcJ/ipva7H+8lt6f1kC55sz/sLTPlFf4k0FlVPR7yF3duE6oIHalesLowzuYdyRsPHm12JNECU
 QhgyrcsO
 VuNtBA6EJUvRCJtuR5bWEZhLyRZ8wYdI84gGwN3lyqWvDkQPxrklXqH/eetMpKVHUDqcIKqJiAWojgWx9JsfFj4WdCWpLSUyrgT92bA2RmnnKR9/BPiq90bpNoM3q/OmSi4NrQrOnTjgnrJIM000JK4U/mer5Ls9HW2u2tFZfu/embC3IZ9Y0l4L9Np+2IUAKOUX3qM6bCf9uX3+FjFRP1SgemJjrtuLb3oq6mp6sbBcnw2To6YK7/LXsJVad/FmCzmJAjs8idOSARPdac+JrtqZj87WAxEHha9Am24+FxfB2vDGlHfamaJFbf3CnmJd7DXnzhTYgKJ16nVWG14DNwTtL6370FQckQyjvwdil2iP4ZU8LO+AtnbG+lw/4tpieZBJUbnQ6biXTdIXHFu+lPorn6klL0drysrq7Rewy82/MSxx2L4avVVXLDVIJV1itkzDvtjtj+kikeq+cwEVOSzwd9L6oU0p+DwpDcATWnZqiq8kjrEoB5X5MP3aJwhZd/tPRvrTOlmkza/V5X+frrliDDaGryomdDGZA5fDInxOzjWHTMYDup2rQ1VOswBiooj22Uln3l9E9fU9qpWlfN4XCf6iyr9M22/LDLc8DrUMvo1ELCSUWETwltGsGcWyMpp5vo3S3mr7cEEwNyuZkbfijxm+ZnOeHH34AZS8dRxwV3/EKW1EbgMhd9EF35mUFxGATyx5+u6OUDzzmOqZPTzcGG9CSB3/FXPgfqLeTpLrSq743ILfl6lLbX7xh8bq4ao9dsgPVGXx6NKBG3arV9VXPW2LX7vqxyGhnngOVmB0DktEDo5V7bsFkfaa1mr0utyPA1GmfSWF47LgIXpNnALcxGG9XegWCVxTD
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

node_finalise(node, mt, end) treats end as a 1-based count of populated
slots (in the range 1..mt_slots[mt]): it zeroes unused trailing slots
starting at end, records end - 1 via ma_set_meta(), and its callers pass
counts such as dst_offset in cp_data_write() and cp->end + 1 in
cp_is_new_root().

However, the max-gap scan loop in node_finalise() uses an inclusive upper
bound (i <= end), so it reads one element past the last populated slot
(gaps[end]).

When an internal maple_arange_64 node is filled to capacity
(end == MAPLE_ARANGE64_SLOTS, i.e. 10 on 64-bit or 21 on 32-bit),
gaps[end] reads one unsigned long past
`struct maple_arange_64::gap[MAPLE_ARANGE64_SLOTS]` into the immediately
following struct maple_metadata meta (and tail padding).

This escaped KASAN and UBSAN because mas_pop_node() zeroes newly allocated
nodes (so the out-of-bounds read observes 0), KASAN does not place
intra-struct redzones between gap[] and meta, and UBSAN's array-bounds
check loses the fixed array extent once ma_gaps() decays node->ma64.gap to
unsigned long *. The out-of-bounds read was caught at boot time under
Safe C (-fsafe-c) subobject bounds checking as part of the work-in-progress
Safe C Linux port (https://github.com/ramosian-glider/safe-c-linux), and
reproduced standalone with the userspace maple-tree test harness (72
sequential mtree_insert_range() calls into an MT_FLAGS_ALLOC_RANGE tree
reach node_finalise() with mt == maple_arange_64 and end == 10).

Change the loop condition to i < end so only the populated slots
0..end - 1 are scanned.

Fixes: a9c6716e088a ("maple_tree: start using maple copy node for destination")
Link: https://github.com/ramosian-glider/safe-c-linux/issues/6
Cc: <stable@vger.kernel.org>
Signed-off-by: Alexander Potapenko <glider@google.com>

---
Note: An LLM helped verify the reproducer and draft the commit message.

 lib/maple_tree.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/maple_tree.c b/lib/maple_tree.c
index f7f51f1..2f7e4e3 100644
--- a/lib/maple_tree.c
+++ b/lib/maple_tree.c
@@ -2024,7 +2024,7 @@ void node_finalise(struct maple_node *node, enum maple_type mt,
 		unsigned long max_gap;
 
 		max_gap = 0;
-		for (int i = 0; i <= end; i++)
+		for (int i = 0; i < end; i++)
 			if (gaps[i] > max_gap) {
 				gap_slot = i;
 				max_gap = gaps[i];

