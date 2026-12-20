Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 25C93606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 19:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRveUOr0
Received: by kanga.kvack.org (Postfix)
	id 357196B05B4; Sun, 20 Dec 2026 14:37:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 32E3A6B05B5; Sun, 20 Dec 2026 14:37:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21CD96B05B6; Sun, 20 Dec 2026 14:37:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9E34C6B05B4
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 14:37:22 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EE4BC1A0E8B
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:21 +0000 (UTC)
X-FDA: 85565370282.14.DB785DC
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	by imf13.hostedemail.com (Postfix) with ESMTP id 1EB5020008
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 19:37:19 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HRveUOr0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797795440;
	b=RoMnhSlGAgcHE+2Z18UUNUS3tYvBlIlCiFmRUryGLNX5l1ugIPY6BbHl6I5WXNJA9rCCT+
	SIqXCmSRl2YBOJ0u9BlKoPsTSwi0Znf5+puMzrcM7OS+Vy8xmW3OxzInIA1X8m8oCjaPD4
	VZiKBX3BiuH9bpl0S4pN45Y7jlgXmws=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797795440;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
	b=Hs+i/7Mx3OZMhD9TKhue/njokqvSNJK8zVoG/kEolIk93rLKp0sAkuRihrg28TE6mPuhNy
	oT95HL7qEo3ZyN8FmDsZ2rq9achKo8rmBur/zNnQGxSQv/N0aSOT/uMhlniYf+A0d6DnaY
	mWFviffqpmICic1CjQFrbXzCF5vceSs=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=HRveUOr0;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of ravis.opensrc@gmail.com designates 74.125.224.136 as permitted sender) smtp.mailfrom=ravis.opensrc@gmail.com
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67eb1a27e56so1358650d50.0
        for <linux-mm@kvack.org>; Sun, 20 Dec 2026 11:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795439; x=1798400239; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
        b=HRveUOr0GsY73/Ilyw0N5bJrz3/ZcHFv8/9C8MRo82ss7FmSAyzv6ELKkTjrHkJPXD
         D+mACXCLmm7DSkYdZ0QmZMItIlx4J5BK04QJiiA1rpLRO0uOdpeb9qbjQrzM/uAe5lgC
         pCSzbfHVZcXzGTHDRh+g0l3XOBZsiLmk1uk58HiwHkskAgOr/Bse6mblzuzRK5BhJZjb
         OzYM2WEcJn3ikRbVjlUbmuBC+eDTu54y6/mHdp4rZ8QKrgOWBu1L1wCvAOKfjK2MXz+n
         /p9g3Qyzy3ShSFe5l0pebg0u6QxyBfa4QtOICkLa7fYlHADTNV2sbT2JYlwRKc89gQfX
         RDSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795439; x=1798400239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ox6ElnBhcGjx5k9Z1loOzMxPXSC0YFkuExfP7NZGFqY=;
        b=DQcFVmlggRe6Xswg+kicA6LThZOnVG34DPcCngZXH4qm25ccGAW1WzCG7PukrWi8F5
         QC0b8Oap0UQMI7a+RDx3c/ALqjIA9qxuVOqINkA0hPGrFmE1B5KOWXyrL32JE2E0g/Y5
         f+tpjCs4q3m9WPTMbOHh27GWrYeWGi0wa/UFAfZ3kTVLidjlRogfOu0cg7aNfz3LWcXW
         ViB8g9wgQFWafvKyEB/fLLvWmwPY3L1xCsVVuW6N8JoRyUBxL2Noh48mgqJw+rtMwg+G
         /+/ojzAq1O49UXuIlrqaVYYfq+Pe8A0tVg6S31NlfTVQOm7hcbFaaLMhLh8g1Aqgr5vP
         1Jwg==
X-Forwarded-Encrypted: i=1; AL+hErG4oFitxPEFficRRW4haKacXaCTdpElvHHcJE4zoEKr6kXILh8jFWTzknNs+gAKEvT1PfrIJo+unA==@kvack.org
X-Gm-Message-State: AB4q+uHfZ3Jce/RNM0uyGvyIGLHf3vK7u8CBWT1g7aWeNEwWK2yr7Sgd
	ui2e5PEd6w0MpHDm8l30bp5g7ttJmdjEg/ZL2VOwcYt3JXYqX9ehcZVVT5Hmhn9ECtZk
X-Gm-Gg: AZFdTZfkY0tElvA3+J07wD76E4EK07Q00i4AjIqmWZyKFD1f6PpEW9BW6/z1k1+BmiW
	4hXk90miUSeoZ4mZ18hHUkvNaRi6Gv6NBDXP7NXZGocI1PdX/soCcznIkOKYZKS2aocfDX0N9Nu
	dvs0BYbmEWmT/BlvtJ6mbKklyS0EwySToKHtGgU8aAg9NMKpAGB9cN2g8us+IClYq3Xox0J37C8
	Eu8DbcvsMTx6d90x/oCEruvrqxSZMbBTJSRDfDh7hVVWzrGx2vfwtIEC/W1E0Fy3R/CtzDG3pnH
	xToQl6BGvgA/YCnDHUzqE7qTQPGjQM4XklarrPoDl3jKXXzVplrWwjNexeeuvxUaR8e+QFqVbPK
	buJIjVthQayBQ3hX/HiZmHe2v11GTOKrf8r60IJZa+J7UqRHz3Laxi6tTKMojXKAT0juq91Ut0I
	s/QD4z+xnxV7valxhy/r0PSDMb7jy80uZDBW+hDK5WzfTEis7bLyt5QeNckxxnSiXbxCzsyjIri
	ps3kFAgSb6pJNL41eB5KBxUg0YHoJDoRysTjODFkbVD8M2ZYuH572EOZiDcVpwHEzDM+fA+UrQS
	KYM9QkZE1LRYQhz2P4Cf1gx1ZIKxBCH0hIeM8sF0aMRo9hqH0kcvF7SNn5nDoqYZ0kZCwqdbJkW
	pfqUiVbdBjBfx/AR5urGSyxl5SwmtN1egbeuTR7s=
X-Received: by 2002:a05:690e:1202:b0:680:abe4:d19f with SMTP id 956f58d0204a3-681d9ef150fmr1992105d50.58.1797795439184;
        Sun, 20 Dec 2026 11:37:19 -0800 (PST)
Received: from localhost.localdomain ([2600:1700:4577:1050:7817:66f8:a09f:a372])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e6d0e23fsm1226029d50.14.2026.12.20.11.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 11:37:18 -0800 (PST)
From: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
To: sj@kernel.org,
	akpm@linux-foundation.org
Cc: damon@lists.linux.dev,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Subject: [PATCH v3 1/2] mm/damon: factor report queue helpers behind an explicit queue argument
Date: Sun, 20 Dec 2026 11:37:12 -0800
Message-ID: <20261220193713.65239-2-ravis.opensrc@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261220193713.65239-1-ravis.opensrc@gmail.com>
References: <20261217205845.42772-1-ravis.opensrc@gmail.com>
 <20261220193713.65239-1-ravis.opensrc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 1EB5020008
X-Stat-Signature: i7w1kqgi6zikb9ainwk3r48g6j6ba4bt
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797795439-749069
X-HE-Meta: U2FsdGVkX1+S7m7/ItYZQ1NUE3lS4rjcW+iziz8H7UeLzyg4w2gSNo8Hs8hnBRkcym/kY2psgxUzio3aG0wU+HSB2YF2K2d/OSk/n7hEiGvKEQxOnzNuM6VKuLbQ+7ojq/ITj1Yf38Y93QWvD//8EadnQw++2PNju8bdxJ3ATuL48xCos+PiEN7fz3WBU+7IZOCavTo7RIshozkKPj225r/2AAsP6ADctRSl5d7gxBECgBwmUrHQ92HJ+WodTvCP+SN5GI+KoPc5JMkXX0zu9fU74fxD9ls9sbbfvyHKDk+KQDl5lMRGT++SGmZe4oHWdm2/JraDMsZQiXNj2g3Y+WlGXy2Sh1QbhzrQW6AGcn+jd5Ut4C3sWhVgEyFX+78vslB0xdeIU7sI128SRPPuK7nWUPpwwQ405ZwBpVnVg7pwqMxwfGo2d4wavC0ZaNjnZ5V58lpuRIiV4exA7cKdRHiygVl0Zp/dtE4tm3EMm8AU5/ex1XyGNSTlqMPUK4Hm0FzBwyMzjXHMb7zxPapDYhcMQ5n559RtMzN6doQQDn1qFFjEGu3vLI1cEPJI49LvBLVbSRpVg1f75SAXltOsHUIXi7SfxGLi+7JEEbJpCsQNEejUKbRnVrk+JxAJhSHdKKATu7enfUkOuiGsNdCbt9yHwoC9mwm4zkOLAsC9It3u6EgYcqaE00675xTBzi1J1g08MvJG6/Y3907XlRrPjODfqr1HO0o/fLijv6uLdGij4DfLrtyn1nzOZBopoVek7pyWgVgLS40iuOOmvnuBz1jQkq7MhcfyKD2wzCl2Ys0FWiG/xK7DlYDe7cJIpBgKfc+DBZ/iJR/J0XqLJqbxjox9TbLxDgdjqSqPbNujCqUOO2Dcr2O48YN/EQlkcBKQbbQ3alPgqV5UTce52OT/biwfxm+QhqwEtrsDSvQUT40wUVO4fessj+3Cd5kGyHmnk5V7ZSYS3B2U2VjcNxv
 jTw4XRLk
 cevZiUvKVIXxTHgQs1FAXlrPpyCBiiEhtBqBH1MubQJRxPj4J1iKT20VGl6b1JNV6Gi0g/JAFSo5x3gAc++BPB2h4AmLbhgtBwugR8H/5ojdKCubPbNRebl+T1SjtVwm9fRH8DAYVv7hw8sWdhBvbd6KvHrerX9GwxTORtkhTG24c29gXPLwdWPs+cPtdHUMtQgaWDi+4yUyH2RMmLB0H3i/j2fY8I+/TWOLChytIFZxqLymjyR2JFHlLTwRm3t7Kve5iHujflTcxRvKe4xLQLasuG4U9mxpbkXyDSHDG3fZ0uLhnSHTshiF20BSbjWYoEmLIZE18T7z5ZMpufKraFbKQWGJHTDdxhH9iJ4hStO5QCjr5yMFgk8bUQuVG3TJV9O8lEKlIuUNMHJByR5nEjlNcrKeyHfmJfmT0E0rgXRbjvS2RVAJ7lChfN0Nt1rwB/kMgk/MRZIpEwCV/97SuvuxA+Rv/vG+un8PZwosNz51+Q+r+M59h0jHWNtcltAXOYLZU4Yh0TK2mS7URfKy9pY8La7jJK4HXCsOScRwIa0oFQneXOZ94fo8Ue+oezbLKsVX/c6nXuGhvNcBqfrKfuAo402aVX7WaNYrApjvX9FZmJyxGnNezW3RsuzIb9NA+K1+mfJ/zwn0zxmQ0a/r5XtAFhBWjBpG/Z+2gFv7KxdZFuPtnpjcBRxGA61n+uiBalk533SIJw6oL908=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Report submission and lookup operate directly on the global
damon_report_queue instance.  Unit tests need to exercise queue
ordering and wraparound without disturbing active producers.

Extract damon_submit_report_to() and damon_report_exist_in()
helpers that accept a struct damon_report_queue pointer.  Keep
the public functions as wrappers around the global queue without
changing submission or lookup behavior.

Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
---
 mm/damon/core.c | 48 +++++++++++++++++++++++++++++-------------------
 1 file changed, 29 insertions(+), 19 deletions(-)

diff --git a/mm/damon/core.c b/mm/damon/core.c
index f0506aa22b28..bc0ed0b9939f 100644
--- a/mm/damon/core.c
+++ b/mm/damon/core.c
@@ -2697,22 +2697,13 @@ struct damon_report_queue {
 
 static struct damon_report_queue damon_report_queue;
 
-/**
- * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
- * @report:	The report to enqueue.
- *
- * This function can be called from any context including the NMI context.
- *
- * Return: 0 on success, negative error code otherwise.
- */
-int damon_submit_report(struct damon_report *report)
+static int damon_submit_report_to(struct damon_report_queue *queue,
+		struct damon_report *report)
 {
-	struct damon_report_queue *queue;
 	struct damon_report *dst_report;
 	int lock_old_val;
 	unsigned int tail;
 
-	queue = &damon_report_queue;
 	report->jiffies = jiffies;
 	lock_old_val = atomic_cmpxchg(&queue->lock, 0, 1);
 	if (lock_old_val)
@@ -2731,23 +2722,26 @@ int damon_submit_report(struct damon_report *report)
 }
 
 /**
- * damon_report_exist() - Find if a report of a given condition exists.
+ * damon_submit_report() - Enqueue a given report to DAMON internal buffer.
+ * @report:	The report to enqueue.
  *
- * @report_type:	Type of the report.
- * @addr_range:		Address range of the report.
- * @jiffies_old:	Oldest jiffies to find the report for.
+ * This function can be called from any context including the NMI context.
  *
- * Returns true if the report is found, false otherwise.
+ * Return: 0 on success, negative error code otherwise.
  */
-bool damon_report_exist(enum damon_report_type report_type,
+int damon_submit_report(struct damon_report *report)
+{
+	return damon_submit_report_to(&damon_report_queue, report);
+}
+
+static bool damon_report_exist_in(struct damon_report_queue *queue,
+		enum damon_report_type report_type,
 		struct damon_addr_range *addr_range, unsigned long jiffies_old)
 {
-	struct damon_report_queue *queue;
 	unsigned int idx, nr_read, seq;
 	struct damon_report *report;
 	bool found = false;
 
-	queue = &damon_report_queue;
 	idx = atomic_read(&queue->tail) % queue->size;
 	for (nr_read = 0; nr_read < queue->size; nr_read++) {
 		if (idx)
@@ -2776,6 +2770,22 @@ bool damon_report_exist(enum damon_report_type report_type,
 	return found;
 }
 
+/**
+ * damon_report_exist() - Find if a report of a given condition exists.
+ *
+ * @report_type:	Type of the report.
+ * @addr_range:		Address range of the report.
+ * @jiffies_old:	Oldest jiffies to find the report for.
+ *
+ * Returns true if the report is found, false otherwise.
+ */
+bool damon_report_exist(enum damon_report_type report_type,
+		struct damon_addr_range *addr_range, unsigned long jiffies_old)
+{
+	return damon_report_exist_in(&damon_report_queue, report_type,
+			addr_range, jiffies_old);
+}
+
 /*
  * Reset the aggregated monitoring results ('nr_accesses' of each region).
  */

