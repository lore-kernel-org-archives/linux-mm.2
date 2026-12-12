Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8E9B6606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 20:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dv3NwKzK
Received: by kanga.kvack.org (Postfix)
	id A90EE6B05B1; Sat, 12 Dec 2026 15:15:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A69506B05B2; Sat, 12 Dec 2026 15:15:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 958326B05B3; Sat, 12 Dec 2026 15:15:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 70E0C6B05B1
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:15:55 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 72C7D1C4667
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:15:53 +0000 (UTC)
X-FDA: 85536436986.07.39F468E
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	by imf06.hostedemail.com (Postfix) with ESMTP id B9DF218000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:15:51 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dv3NwKzK;
	spf=pass (imf06.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797106551;
	b=PJfyoJuaqgd8ObV+Vf62TlGP3RYVTdH30vNSUX/cV4SDfUJ6jSBxxkFWdge7Iq8uo40qkb
	YhbPC0I/y1Xam9BuYUf/e6XZX3Kv7leKm60qUstK6IkrEj40PrdmbHLqxoxzldLVh5ZJlM
	yRh2XrU1RNRmN0BjIX/3XZJnMmHmHjU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797106551;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=wihbE7x1e1+dNkR7lzpxhUzakjz5rXweUrcFmJ9iCjQ=;
	b=S1Iw1MNk/Inh6bkcjCzf8OmgqAM9h4YO/UNCtZVVfZYbQ/mbTR0wFhysXwrw3YpAmCry8J
	Wm6NpfIxTB3f4F13PVAap/wgPnKN4fmGUARujaLaWp1P0PtiuyQp1g5v1wiOjdOWJ2ANxl
	zHjVyuRT71Nb5AuLFEqkP8S+O6BdJz8=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=dv3NwKzK;
	spf=pass (imf06.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.182 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-53664b4860bso24466181cf.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 12:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797106551; x=1797711351; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wihbE7x1e1+dNkR7lzpxhUzakjz5rXweUrcFmJ9iCjQ=;
        b=dv3NwKzKhKtH7lkGk6IhvLlgKoA9k2Hk2gduD2/p9ykmZ21lq7W2rhNNqhFd0l5Gil
         Yu2BmjD7lUfSNznJ79/e6yakmO7pU5dcpvbyELFECZqkktnAmhhrxp06h2Bx7Ltn3g1O
         Fi6HMSqkePG756vAqIPraAwpHWj3vmUtZt2//bpov7GhXh9J1RAcmh2GPvDKAu4wDZ1X
         pBE+Y//lJ1ecNA43XP0d0/llU/dy5Unyhg2lOKPWIhodObERZ2oGrqXFZTEoKOTgXxn1
         UjQIYj8g8Q0grz1lYeqgKT8CbALeWlawLK6vZN/HxlvENRguzqgQM8krXAaFYFMymsKQ
         BJcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797106551; x=1797711351;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wihbE7x1e1+dNkR7lzpxhUzakjz5rXweUrcFmJ9iCjQ=;
        b=u2ES6HiDCU2xxpihylaIH+v77u2le/i50mgLifBq1Hdk3PrevxOiqzYfMwCey3Fpen
         U8eNALQozigcQzEDKjvs3+ZfenieJBj2nt5a54u2YKtJ4L/x/ImWmwNb7dXP0mCF4f2K
         3AbJGFn6+OAIl999jdxqnQvgu1o1YdOul1rDIT2cksLk8AO8GHvG2quuuuhy2KY8wczM
         4zGzwN0FYdIvFvCZ4JSRlOTuUL742DJ4XJ13oP5xh8IilD5P6e4AjmK5c6Np8+4pkL3s
         L6uFnHGqC/DJZ/xeL0RlN9zHm+h40Bb5PTQDKTSrxr+XT1M5qrYDHOc4jMyZzPlM6JKQ
         Tutw==
X-Forwarded-Encrypted: i=1; AL+hErHMuDVbcLvxry359t8cAs3igdz3v1zLK/1zPpv7IQHZAF5LV+bWl2tIBREylR2gXXLKedUbx4NKVg==@kvack.org
X-Gm-Message-State: APuU4Z9Amjm6daV1H7iJEORF6Bqy1W8zOrhmCLXP1CtWRDf0zWCcedRn
	VVax23FV5N+m6kbzC+8sgaUNLWWf0oRDYchCiwNhV2HF/uTyeFoxnBpU
X-Gm-Gg: AZFdTZfw12qBp5op4BnHIkQRYnruopZm93yR45ky2Z4Zobu7VflW+mLOLmtEIqqur5S
	rq4mlCbCrbvNguC4UpMbCVY9NZEY8bRU/fzDxABupcDahm6l0ufDWOSBjUlTg2y3chKWRp48gG3
	9wGWtfCoXuaEULzVwKRdWrDZRewlS7+TuNzVek4TtMFXYpwAUUv19x3+HTBseTOiANVn+OFgDf7
	1yJ8PFDv98CZ1wzpE141HxE4Ph4nTlk5IsmA8kGtEe/FOS3ONmk65PvCN2do3lpQ9UBpKAoKpLY
	gFHENf8O5D6W4HgmN0R9EtPEpa5qQHEBst7R1MHaUQVl4GD/hM6FuyHyGUSStWKqO5EnXkWWydM
	NeTD0b6a69gwHdnF6Ciuj5fpyaeC9MbstiCKIhExval2qWV41WL+mtcKin567FI2e4SsTBLj7o0
	dWIPWEVKbbqvFwzhMPlN0oZvLT5mytcEGTIvLm8/0mQSfJHO16LCQlZh7MOrI0eLDv2/7gljsqS
	jjgRVNT4Yy2ug1GH+09C3KfdWzKRVOZv9V7BYiKZ0YhxCfY/BmScGZUkOoi470BDQR4Lt9WuZ1y
	4LzZI4Fo9IAtR6jmVO6itAJOc2lTRIYxlUGXNBhqsI6LtNcezP+P1fsEI4bsPH+nKlkmI46nSEe
	qFyKr
X-Received: by 2002:ac8:5d4e:0:b0:533:9381:7603 with SMTP id d75a77b69052e-55eab58ac3fmr33083741cf.12.1797106550924;
        Sat, 12 Dec 2026 12:15:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405a34d79sm634856d6.18.2026.12.12.12.15.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:15:50 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>
Cc: Christoph Lameter <cl@gentwo.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] percpu: add kernel-doc summary for pcpu_block_refresh_hint()
Date: Sat, 12 Dec 2026 23:15:47 +0300
Message-ID: <20261212201547.38-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ugtpfrb77oaygcocmamjamibuu8d8x6t
X-Rspam-User:
X-Rspamd-Queue-Id: B9DF218000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797106551-258463
X-HE-Meta: U2FsdGVkX1/9oOEd9A52jVKTEGmzmEekWDD2aRjUOOdMTrNFUAGCyi64O0HJrsbJRlpApY/BxJ0k+/c5iBbsPzn1KI/X6fndEhLuaEMOcBQkQY9neQihW+QBlIX4EIdyPCJr1VQVdiNz8BAY0TJWMoXonx7sPOlJMZPgHr77odPP/mESmAXSfwFQvOyCtDGm2g54CqPIiRfcGkKHiK3KNWsfKHDdgdtsXG+TftpfjcebMI+BqhKtuxWBO0OmyY3zDm3VIHBaT8fTh9kLZry4ysZLpS3eCQwRIwa4be9g+MSMQ2gUwG21BStrl3IlHT7+GhkyNNm/h8JPEE/y80snZjbmCStPlnSJ1gZiJ9S1RArYikyMevVHcNlf0v3JmAcbjA6/y19X+MMKBN9S0Ml0it6l72ZIfxkuJ8gQYapgm52O9PEFJAbE7yiaCCVGAA958LEptCyRdc3vtY7M0dJzOUqPVlmcN/t6BWtc1Rd/b54MQm6pDoUzvwXy1p8S2BE4faxcFdFaaTs0fTVwdKlF+KagfOeEE8NQWHOpHbIBoqdF5EKGIiPlKOGevBpfMtQVJMIRSZx1hDs1uP+cx7sWLuViTmg4gsmmatu5L4kOoc6cFtQ5Wg88SLmtLY0XLhTXsD81ndRpS182hjAp+X/wQUc46CABMqYvSlyTWjwANpdMvNgBhdt7CtLyVylkQf2ygrcgHIvpD0tv87uBroBtieRusCGJ1Iln0TsNpSpTdL0vFIZuHQqoudqUVJFtyVDYqFEQyt4LHZSQck/StnPEm3XMzxRSql3zYRlzXMTRpdLgMA0JIUOUHeAEx2ncMDv7ZVZLfj877P/qRWJbaMlUG84cdiX7TDpy7G0JsJvEHUgu9MqClwo6XwpnfH3FZLpoCQjn5a0eXHYE+bjdYcy1Riyt6ApiHYtrLexYyNtIVynegE3eNryyc+m+nbbSObQv1vCupNx3Kg9q9Vat+39
 XTc+GKRr
 hmjC9eKyW4tq49u5KJ3+7UhGDvwEauyrnnOQFIhXnAr0f8JaVrGY6e7VzMM++qMl23pl6UsevvSvxVwJBvPnLIaREBS62EU34cg3hwZKX1KSwKfy9jBKAm+7Ke8b0eXuaIWyZdi/kMZsHn6VOdKb4v5cSAEinVX4mTMDITN2wbI/LQ0cZtGwoR9m52aN2Rl07F0OVm6qRFQXAaUy96S1LKzCrlibF5d4f7tI5af1G66hBDNVCmpaUgkdtyNhrV4Kvog+kv425YZ5UIXKY+OPM0jZB2pNQmy53Wa0ZCAvC0gDYhgWCsrd9DrEI+/PR7n6xXplV0XwZ9Y4VtZSiYEfn9e9v0788jCa4izsRMjc4JLOuvVe4z2AELqaG+8IaSGlNjKX0soUgY08na/6JevXUrosyz5lfYxe9guzZHGvHB7ICZLlA59p5UuUqavi8MnDe/c0QQHESiLuzPVnJaYyf74GX32Et3Y/fOLE6bO4n+mbvMpLts5VgKuMqJPiIUwji5unrf4w4JxrEKoEI0hSPRzysZKCER4W2d6EWejwQsYQPQg7alKbtecBMa9lurpemMFlzRbTAHij0Qy0EzA7kkrauSu4jIILfJkzWwVJVatFqcTlhMeG4SB77305aTJdCeS7OuJoJpgzMmYviLuwWnktOrfXRWBVs43KXObqLWMg/DYxHQHdCiQZDWCKxN0ISM/BM7TH7EqW77KK7vZFMcR+ROhfS7cZicaHe
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kernel-doc -Wall reports a missing initial short description for
pcpu_block_refresh_hint() (mm/percpu.c:765): the comment starts with
the bare function name and has no "function - description" summary.
Add one so the generated MM API documentation has a summary for the
function.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 mm/percpu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/percpu.c b/mm/percpu.c
index d7883507dc15..1747adfae33d 100644
--- a/mm/percpu.c
+++ b/mm/percpu.c
@@ -763,7 +763,7 @@ static void pcpu_chunk_refresh_hint(struct pcpu_chunk *chunk, bool full_scan)
 }
 
 /**
- * pcpu_block_refresh_hint
+ * pcpu_block_refresh_hint - refresh a block's free-space hints
  * @chunk: chunk of interest
  * @index: index of the metadata block
  *
-- 
2.43.0


