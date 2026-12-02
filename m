Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DBBBC60A381F
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:39:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AHfSj165
Received: by kanga.kvack.org (Postfix)
	id 96B936B05E2; Tue,  1 Dec 2026 21:39:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 943216B0618; Tue,  1 Dec 2026 21:39:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 80B346B0619; Tue,  1 Dec 2026 21:39:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 5196A6B05E2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:39:32 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D3D411C1F11
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:31 +0000 (UTC)
X-FDA: 85497486942.17.EFAFA93
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1DB77180004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:39:29 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AHfSj165;
	spf=pass (imf24.hostedemail.com: domain of 34IQPawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=34IQPawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796179170;
	b=Izueo1P5fF1pBPuDIIf29qyMPUgrfih0Vvj9KKXtMC1tyOVNmB6zp/wzmVE6gUZo4l57R/
	UYoaqySMtPwjpoRx1Ds+bBx+jalHzucMOKrG7+9APE+dumHf40J4/WLX0wqV02Gf3Nr6e8
	X8HVrjYrFJDszIbcoPfRvfCEwaMHi7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796179170;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uYM6bE3hfstdDWUjpvRSDQ+mOPm6FPie6rLt8UvL9Ag=;
	b=sK+v8TuUymRasVXP/ROY3qyPGZuv2cieHatl6hpqV6/22m6BGfxUvQ9rw48shPyRm8RPxF
	Vphp6u9F2LyxAzI25MbUPMsB3KOFjFvI+6VtNxZ9mWerfxw4yxAVM8rxao1jAAvgB/JQSV
	guRg9yv8zNKS1PXNwQzqBC8StVVLUto=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=AHfSj165;
	spf=pass (imf24.hostedemail.com: domain of 34IQPawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com designates 209.85.216.71 as permitted sender) smtp.mailfrom=34IQPawoKCIcu4sz5rs4zyrzzrwp.nzxwty58-xxv6lnv.z2r@flex--jthoughton.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso10139241a91.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 18:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796179169; x=1796783969; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYM6bE3hfstdDWUjpvRSDQ+mOPm6FPie6rLt8UvL9Ag=;
        b=AHfSj165qEcFTpotA6KxMnMDcnflzsOVA0Yiq7or+p2AOTEGglMh+N6/nC4bI5ei3M
         gnsl5Px56EVtaMhsLZHy2KWbRoxRy6rJQzPvPBrz4eLLBZ5nCBTeUXci/Hjc0hJgXjN0
         wxtWjXdgQEdXFy5psKfkVgQRrn3u1yNpmYKZ1th65sg6NcALgQ9C+Z5y4oHtFmpSrpmX
         2NgA1SPmx//7eKkSvJXqtt4qDJav8zC9jVQtAEZn99ZiZ69xh+RDxRBG12YLKVb89xN3
         REkt6+N1ZqQ537zVx4EElPMaU+Msu19+/y0tMzk9rpc4wyXy4Ef6BRmnoIwRRGfMILH7
         BaRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179169; x=1796783969;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYM6bE3hfstdDWUjpvRSDQ+mOPm6FPie6rLt8UvL9Ag=;
        b=ISO0hqnRRzWs+ivOhNOnKQ9Ko0/reTRtG1Ba8iAgXH2WBP2oEvubjKk2XMmEQ7foJA
         seA0yBKR1eBmidcSdDWjG4z2mkU9KK3XF3IBNlmbml7COS4Nlnuv/FWhwBVSE3/n8fW5
         0RYssFDihxa39YI91Oy8Ib8Gkia0z/9gJ/OSNBhXu9pUAiz6c0jvt7v8TXFymGHfmoPL
         DVZa4/S1EC/UUh+UeH+zHWPK3Q+UWg+gW9d1jUFcrq9pxbgqZXdVrj/8LYzKUuphOe2I
         4DVAKbhf+uR8EUCGECas9Pxfjv/OzgGxD/WS1cYl/7YBwSTK0XFqsyPCOdtARHULTKWZ
         l5Pg==
X-Forwarded-Encrypted: i=1; AL+hErGWArpfrZiH7W+RAZuomr+Q3DuMnZPJ76fiq30jDZCMbFa7H3ACMC8Q0Qbeha/sUJf+//prjlUpRg==@kvack.org
X-Gm-Message-State: APuU4Z/1LzDvmNWH+vrpGd4zmuVVzUyXfWfZdIxgmtpOfHhDuf+iqfn3
	I55Tzfb724W+82qx4tIesHsjDWha13Cnv37lf5vwqLqD2ruUkTL8BRDIQTPQVvQOBMd/Klm55rG
	QHJESOtsFyhHZyDIRt45Xmg==
X-Received: from pjbov16.prod.google.com ([2002:a17:90b:2590:b0:3b4:c0b:389d])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3e81:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b41c7bc57cmr25880218a91.6.1796179168402;
 Tue, 01 Dec 2026 18:39:28 -0800 (PST)
Date: Wed,  2 Dec 2026 02:39:09 +0000
In-Reply-To: <20261202023920.595207-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202023920.595207-3-jthoughton@google.com>
Subject: [PATCH v2 02/12] btrfs: Don't copy encoded read data to user memory
 when canceled
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 1DB77180004
X-Rspam-User:
X-Stat-Signature: 549oyu8m3cgymsw5tfi6cx4wdb5ha5wh
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796179169-623221
X-HE-Meta: U2FsdGVkX18CGQBWs3aS891W8YdEyUUvz3jLk8MoF239g6ycaUTgbgKaQA5aYmHaE6pqScgygu1Po/0Q++lDywO1fSAaPmziKljyVRWH9dqFi0V6fdHTVVSSSGe1qTmyafyalYgdjg0OU2kEzMbQ0XIXWkL4RypIZ5o2lKynwT1mZyrXfJVbIVg60jd+U7uD6ZtDQLeQjofNzEEN1Dw3vUQ0XRcKENuzTaqli5LRiP1hvyjUg7OxcCFBRRQFbFY3nQmeeY6ip1R79wYC6UQRV//8pcYS3mwn7mSu8ftLKKzwyZrDgpQnkpit06+szgS3rsIodzNQB1Kr0H75jS6ElKShHHKJh25PKreC7ADXAwBLjlh2D0ujrAyt6WzL/f6OLxLYQ8Af4rSpgXnkZXp/6EoOtQZiKDV7Kz3eBRGdDLithpd2Jbbuz6SWK2rG1UPoiw9a0HXk6kQTkKk7Dv9xhbfe5hLE5Na3EPclWnncxm8URChg0KIHa2DZywe9k/prM5LM47wvou1J4k3+MVCp9Ie2ZQ73ZZNzjoY885PIVkXxF5fP+PReYbVXy6YzP4fxfusZlASLH478nQbca83m6s/sg7uOxtjo3Ud5jzbbTJLgdwRBqijVvlYTNBggkMsRoSmuoiAIwLVW63elB9XhC4t5eHpykt7mGFLeFYVoQH2xl4atU8pQmSnSbhCtSCBUWTbHBOVZ5fYOv5SkrZsE7px+qc/XDnMBWfOkz3IGnzMoIXabjOjCv4ibejYHYCwLjF5o6VKT0eP+gOiGumgb30wtD9/GghxGwVbf40dzbA0X0K0po0SKYOFjKcnuILhvJtkIkzcTM/xPGOONLzNaxxbAp4mvSuBxa9blpouWWikkLJNFKdRGqUokPXq0e1fJOEa3h23Tiz6TvU/9+8rghTbwFJHP0aQ9l+rmz/KruNwmwOLJyzcjw3VfNT9ew6CXn8ZzkLSZh6NncpLWYFM
 +PEmCPNl
 NGh3jrNm8Rhb044SalHFCR6a8c8RFGRU1OHB1xFZRdD3/CSm5KpAguqO33S7f2/gLGiHOpLKxSi0NNd1ROkNbbiNMrF2IA4HsFUQ7gY9ioM7Z//orWVkje7hA3rZj0fX6/9y1DkMTha33A7bqFh4mj7bF+p3wwyJu++YlJraE+s/87lpk4pFUb7amOjjxskpZ8IomjMbSikV4pjEDij0Z1In5kHGw8J0KAU/BdRrvYpMKyzr3eL06DZXZ+99BlO9bPbmCB3wooTg6HKRaOUah8kotQxdtUQ0R9UxVLemsgDH4E+JkYaW+GwyqS5sbsXSgK9MXLdkq0HGsXMFEWG76c0GOlnkp/QNSGluBu/7j9bbbCyQ2Bjo83qugHFeA4TPTVgwoYsQscj8gfYM12+ZOnlmrS7ByAe6QLJaU7cGzeqmcJLFSWAZ3VFsv3bQvPYzyv6T/uUhN1muJHctg/Pcp2Yp5uNWd+89BbUzXVpanzyH7HKNqcx7bUfsdl5UINvgerNB3k6HfGNvNViwNvu865XWeMLYkpex9K71FWDoCgFHaBJD1PN0czkrdSria0l1ak0g+6PnIwNO7SMYutSeVyo4rTbZgkYAcMgQP4OLmj4+zobeoLmI44OY076RbZOtvzLnupn1MTSiZBtrlkz9+6zcVQZDmTXIg2hx3exzyBKmevsbCoWW+NRz9/7hzNvtSfy1a3v0JYNtrJNZdUZ8qd9hoQQR2dWwJ3jIxA3CDRaiRo2P+1B8+YdZDLa5MgPi84Cw5NftnvlAh1Ktple2JYtuUZH/aa7b+sqFlHzvnJBRUBg0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

btrfs_uring_read_finished() copies the data of an io_uring encoded read
to the submitter's buffers with copy_page_to_iter(). It runs as io_uring
task work, but io_uring may also run it with tw.cancel set from other
contexts when the submitting task can't run it: from a kworker when the
submitting task has exited (io_tctx_fallback_work()), or from
io_cancel_local_task_work() when a DEFER_TASKRUN ring is torn down.

In a kworker, current->mm is NULL, and the copy does not reliably fail:
the user half of the address space belongs to whatever mm happens to be
lazily loaded, if any, so the data may be written into an unrelated
process.

Don't copy the data when the task work is canceled, and complete the
command with -ECANCELED.

Fixes: 34310c442e17 ("btrfs: add io_uring command for encoded reads (ENCODED_READ ioctl)")
Reviewed-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: James Houghton <jthoughton@google.com>
---
 fs/btrfs/ioctl.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index ba239d0d1a6d..51ac911c8afd 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -4633,6 +4633,16 @@ static void btrfs_uring_read_finished(struct io_tw_req tw_req, io_tw_token_t tw)
 		goto out;
 	}
 
+	/*
+	 * If the request is being canceled, e.g. because the submitting task
+	 * has exited, this may run from a kworker or in a different task, so
+	 * don't copy the data to the submitter's buffers.
+	 */
+	if (unlikely(tw.cancel)) {
+		ret = -ECANCELED;
+		goto out;
+	}
+
 	if (priv->compressed) {
 		index = 0;
 		page_offset = 0;
-- 
2.56.1.911.g883d8bcb20-goog


