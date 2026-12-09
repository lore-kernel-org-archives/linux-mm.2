Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3D3A60A2628
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 16:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LTXm8Gz8
Received: by kanga.kvack.org (Postfix)
	id 54DEF6B05BF; Wed,  9 Dec 2026 11:38:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4FF176B05C0; Wed,  9 Dec 2026 11:38:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 39F366B05C1; Wed,  9 Dec 2026 11:38:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 083686B05BF
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:38:39 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 82A6814034F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:39 +0000 (UTC)
X-FDA: 85525003158.19.C978139
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by imf11.hostedemail.com (Postfix) with ESMTP id BC8C340009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 16:38:37 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LTXm8Gz8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 3DIQZawoKCNkEOCJPBCOJIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=3DIQZawoKCNkEOCJPBCOJIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--jthoughton.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796834317;
	b=A9yBL2IlVbeZXgRsT/kuIj+vdIKht6KSFmdJ3XwoZS2PUZ/lieIvMmAyt6nkrA/2sM6ceK
	gdwJOvt1GPMZEss/gX2fi9Q5CFtRVj0CL700ekWLKLfH8cnh1rrYxfGkuCnwIqQD/fAGrh
	uRdyFT1szHr6mKQG1Po0SEUqHfBgl3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796834317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
	b=T7gMYYFauIhiYhFfWmjEqhFlkBB8YR1SFyVzxghKOP6rqqjkNu2fUjKwq5MtxXFcBIWZ/F
	HueYbiF5J0dx+4xo4Z4h6XTxPeWJuUPC+4ivrLRDY0XJT/DxxuCjOv3Q3gyAiv/zVzjs20
	snCF0zk7r2ZwXcKvjq4a4Em7sTBYzUM=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=LTXm8Gz8;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf11.hostedemail.com: domain of 3DIQZawoKCNkEOCJPBCOJIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--jthoughton.bounces.google.com designates 209.85.214.198 as permitted sender) smtp.mailfrom=3DIQZawoKCNkEOCJPBCOJIBJJBG9.7JHGDIPS-HHFQ57F.JMB@flex--jthoughton.bounces.google.com
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so16027075ad.0
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 08:38:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796834317; x=1797439117; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=LTXm8Gz84sS9Gy1VZ3GdsGNlc0nkol1SMqVwdB5Zd6MkY9rn0ydcQ/Yok/p0QqMzWG
         OBm3bbfkscNjGI8YypRT5j9Jtk/WCyBd/BghRYDeM89/4Vbk+gtWbgNY+iFmadeYOTL4
         14LES/ADHHB7BPeoQFcwGjcKp2EYk/wflCKE0ePdxDUyrFGmlzVRRG63XLIuzEVARcGD
         ToAzd120cMK30o42YDgptuqcI/IudtIKFl5U0nC7Pb/ZE9SrLXKpC3pH/e68HWtzsqB3
         0IzDnqLfVAJeViS2c5Si6qcI/3luDFoGZ+RTEpKjPgiWDR7rPakFFdZf+fAxz4o9eoZv
         iJ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834317; x=1797439117;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zL80qH7x42L8I11NFwxu+EgdjXiHVv0FPC5zY3YWJl0=;
        b=A/UcE+oObzHwtLDkSUf13gWW5DnBiAoCjsP2bE2g8z3nO4+941htZwZ/PPGkb3eskp
         Z49vnNkF0gXeESHXuYkTTgq5z8EsKfer4Y+5A6mr3gYdqhzQwrMSIuMZ0gGpZFcVkE3w
         ZKnabGlquRiCSW/f3BPR5QCZrEcbWqH0mD2rzJj7odtCQWZpG7hD+PPM1B8+IXVF3DML
         cBK1jWS+5jhXnM7LeRx5jEiM16iMt29cmEVQu7IzpufX+yimrmlq9Fbtj+8Wam6lnZb+
         ctl8edM/I/xCw7a/zTssCLI2yp4rxbCgYaHaoXD510HGazyDdgLRbJxrIHjg0sZLNrSk
         BYOw==
X-Forwarded-Encrypted: i=1; AL+hErEaQwAVRCbx864/XfxUwCqGbxNUFcmji+Q+LYnA6XFZeqteFYoWO4HKp+zXmlFtAPChFXcEMek6Qw==@kvack.org
X-Gm-Message-State: AB4q+uFNUAeo2wg/FaMVU+kDQcZS81IIxV/Mgqw3GtecEJxKcrCSjsRm
	qqNOoL6xeGNIAsZnYtBuUWlr6+B08/l7SlSyyWwVTBPxGsNsV7LMyql+ONYo/VqCy5XAvDZLcWF
	DIpSllFj8n9mq91g6gTvsyA==
X-Received: from plpp17.prod.google.com ([2002:a17:902:c711:b0:2f0:2f04:d740])
 (user=jthoughton job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:c12:b0:2f0:d976:651d with SMTP id d9443c01a7336-2f42c42f50amr22729315ad.14.1796834316365;
 Wed, 09 Dec 2026 08:38:36 -0800 (PST)
Date: Wed,  9 Dec 2026 16:38:22 +0000
In-Reply-To: <20261209163830.476066-1-jthoughton@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209163830.476066-3-jthoughton@google.com>
Subject: [PATCH v3 2/9] btrfs: Don't copy encoded read data to user memory
 when canceled
From: James Houghton <jthoughton@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>
Cc: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	James Houghton <jthoughton@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: fzstmwipnrg3turf9wquayfudr66c4xr
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: BC8C340009
X-HE-Tag: 1796834317-920657
X-HE-Meta: U2FsdGVkX19UFvisFQKXnp/ivbkxUVy4/Y0PiApYngup4jx3kq5vzf1oW3XNKFoi9A6F6OmV0qYEMjvR/poy5AQq1TzF4jnJ8H7xVVdrzVzRKC6AuZ/ehiDQvdkn0QpOO6C7TThPuHLJ/FpIPDPQOI/YoHgvTr0V+G2B0cmb7AbpRgTuvpJfsoiA+fSnzBSdbXjwBl7HjNqG1fqxMu0BgDvGxOAmtcvpk5nxzOR3S7Sz5xjZGXqV+zDphu04JYniKVMH8BXSe4hj6Y3EZ5W/uaFVM7K2/IJdZ0cpJIHNbVPdapn/t2xpZMBqe7IWd7lerJ6t3/bYMyJlRg5zz7lQGYlz4cCk24fFztTCjo1FrUg8jfcFmkc70Mx4pHkWq/Eu4OJWGHiCZoI8QDZVme1aRUa2EjEjFn5iRPku7xhyL3SH4lxk2O2Gq4tUkcDlrX61dQpYgZhFO0RmEGYQwSOMVkVyZa4w/svabbYh1VfZ86EHmPPVAt8xBaR96zu5fGLRm4TChdoYDoSVnm4XjBVVV4s1KAIgK9AHoYkoXKNCrTDO+cbEw2/W15xVu0Z0awv9hDWwigWq0Lqm+enK83uQTpIpLKAuowNt6J8pWBFtZz4Suw1h3rO8d9PqLiyhuz177fu8Jdvfrun2VpovItN1X/lLrMvYh8IhBPMjN1kBAeZiuB66bLajJoFjql2dZkTq2Wrtj38mMUMxwgCCuRuV1kH/c/N1zaV7qGTxnRk8dRa4g9FMjmUGf+tdkv+di4i5bD+wyjSD2PODQNcg5a8+XgxOBQk9svpyRdAaMj/9LAVhTxV5shAZzHNf0fpHyqEqSD0rMOAPoXyb2JkGqzS3oE1NsUP/1tKQi+38cuv/pl84/yT6V81TMwwngrTh6tQ07e0+oxKcLU9geQZ8cZROOBajsQ2roVlkKIWg2DoizZgjYqshJIdFeOPrvAdt1o2pq43cHW1yaddcMSWdYy0
 JsYWtsbv
 ekxA1uIFJPL6M/gDOraGTk2quzHAE4G0xBaO0OiWOH53NUBGwIUJUahiMAjQw2UUhK3hiVY5OEPT2zuGQzotBHLPffxsFebBtZ7oMRd4rKqfWt7+01MJr+pQwVtIpBiWZp/cXb5ODB5WwCZ37sGnygeuM7nbdIumjqzSZoTKOGzJ8X6UGHutGZPSsjdLe0VLwkmxHipBFIsqOtD7PkWHXXlH0URS8fBxXvX++myiP/E4TvH3vri9ofXnmV/rszr+7SPvYckz/qB7X/r8H3noLh1pH8FE4ZzdEimwK0Vf0cFQphDgifRQ3BFhS4BqhABvaAyF8imK8DHlq4QYS43cGxpwOd/GWByQh5K0cuJNyqsVAzKroamH/+TanohlL1HWgkhtIiJsnpht1koGVkpvMfAbAGJnZa0GcGt9U3LhnIqCC00vHFMg4lsNtNbH4E39nYsTlfVuXfOfypiOKVuJxn0tK7/qltMP4ksvIGrjtf+hHyvfDRylIJzwy1ceIt4OVLff/pQwDIXYgsB9dIigh5B7h1IqnL6b8bDvJcmNT8SIWnad1tkinggs1J5gsA/5b0gvQfeBNCfGO3sgkhm8nqdb/QvdebDQkAJHR41T51HJ2VhnAJlEB9KguC3mbTYFxpuyWnwluTrVaMBJsrE6OS+uF+5xm0/p7uy5RD1BXKK08DcqUpUGqRbmBCkQB91QiqGP2wJM/NP2shja6X22VGpQwHtIZn1YW0/J9/rTFixiiwiANyUaHi5DXaKXjmLbMTQiPnIMPpYazkdtaziaSkRx35ztJ+/Spl6kdRMuXTLJ7yiH2zeTPYtndR/JDZiWI1lLmDEORbSdpTBh1tt7MIzaj30Tpo/dxJC9IfrG78iTiqvq7Rb5JWF+yKdBdWSDI9NFnXyjhUC7/BhA=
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
Cc: stable@vger.kernel.org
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
2.56.1.987.g2ec0ab4260-goog


