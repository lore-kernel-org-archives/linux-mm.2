Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8EFED606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 04:54:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=DKA6meYE
Received: by kanga.kvack.org (Postfix)
	id A35F36B05B4; Sun, 29 Nov 2026 23:54:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0D446B05B5; Sun, 29 Nov 2026 23:54:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 923946B05B6; Sun, 29 Nov 2026 23:54:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7F4086B05B4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 23:54:31 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 04E834054B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:54:27 +0000 (UTC)
X-FDA: 85490569416.15.8D268E5
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	by imf30.hostedemail.com (Postfix) with ESMTP id 1F5C280002
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 04:54:25 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=DKA6meYE;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796014466;
	b=IEutX0e8nSUZg4bNgCIV55xfu/JHWNT/WXM8FAvP6DLjBnLT6+YO1RDGXdFTgFL8L7AYgI
	UW/BzxB7TskQSdJNJq6iUIbqMrG8J10k/avOf+hr2LdrwDKMt1A2+VQG8X2YsQGt5MQ80e
	jZF70jStmc2/epobxoEZ0aIGn4Uit+A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796014466;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
	b=rsE75K5iXh320qijN8P614D/JG3Nfqsf4nXwz7pBDDGBj/6leuVxhIgOWotAvQY9I9RCGM
	1PUxfyhl5EvNU8r2K/msOblpIpwsHvy5bsj7sujIkqEgdBxPoPkAgJW/CMW2iEZ1RHocYd
	HOE5Gn7Q+aONq/rbjjor4+q2NqD7IXE=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=DKA6meYE;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf30.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.176 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso3826187a12.2
        for <linux-mm@kvack.org>; Sun, 29 Nov 2026 20:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014465; x=1796619265; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
        b=DKA6meYEMj8oF0uUm4jV+sfudDxx/Q4e+vTWg1DSX7RmuZ8lOiqoLHdjmXBbAM/GQJ
         0JcHS0cMKvwL9h4un7ifUhXN6PidNKanuMHTIRspALAHBwGL8khUqeFb5atoFuMzYAJH
         v8h+3YlCF6WzSBBE2pEQVckbs0tjzkYnHFTz8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014465; x=1796619265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ko+GtTSlbsUeciBfHXf5tbFKJk50XNmBNuNb19OkmZo=;
        b=zNhDnInYzrxVLKGC9zZrsKRcocqkDOCbBw2kUA3JPoaRzeKIp3kcL3ib85l5ouSMiS
         GwyMpCL6sCklWCv3PbRgYrdb4Arg0CbMOhUoXq114DZuIXjVwR9e5cFO74dkOK7cmt9A
         KnVe256HE2wJ2+Tt7EVLx8DJWuuefYn/HzhVEbccxrsaj8/Z5no/JM9+M4L6TzHF8wsJ
         X5Ac83oEM9e5w5nl63u5mXr8ZN21oYDJ+Mt6qUdleSYfP2OJgC0fWc01TeTxqPPHQaLY
         qkWrQF5JxMZhSuIgxkte2hJkUlyVDBJ2e8Z5Nz5R8ocJsyhj7sFXH1w7QEjtZSnwdOl0
         lIJg==
X-Forwarded-Encrypted: i=1; AL+hErFFl9HYrCwW7JM+jPMWhtqJxmfrpsndDo1aUcnOjmvwviF0b1KO/bjjYqv4YkBOl3rwJDW+OMvICg==@kvack.org
X-Gm-Message-State: APuU4Z/+1UQ4VSp+ow+K7ODM5jKe5a1BbWlCyBLrgawUTTumK5JoGiKu
	8WsBAS9XmsPNbNgJNmT73vczi/gfSvRa2Ye4RedO2YmiwS+zDH/U5MfNO/zjbkzS2bkod5QJxDl
	L8pU=
X-Gm-Gg: AZFdTZcb8Xl2Wdo5sb2OiL0mjUsmnZjVTIepWzgHZmuiwbL9nrlVXTca2yPEpEE1hmj
	jDc1NnRMK1tKTTZ92+8kj1ImikjtnbGrcO4C01Kq+m7SmB50oFF+kWO2j+1mPCIX8w5sN0HQk/m
	zO1SdDF1PSgMSy0cLwzw51ct/MSUaDtxxQq1DxB8cyMsKO0jJ+CniLVTYwaInNqVAZUp67WIV1Q
	P1JIlUY/k2Tt4bgZl1gEQojoayTuvXghFk5eus5DPypCej80SPa+OQMlCXt2NoFePdzWjBLyCKC
	2sVUV+df5ZTZLzKIVYlF+WMHWAHENeJKe0bDrKfYoOGabcItRewN6TNBtnJR8o4DhMTnFlwJDit
	xeiTRycJIQvt7BxymxH07MHGT8Gv3rxSr93jJql4Ouf55RJ15NWDgh7pc4L+tDbzZ36zhLEpAvg
	2/fovuYtCbwa+EXOLjaqMjOn3eAt7jrT8BuQa/7v46qA8U6lz0JRA9UxnORHFkNxIew+gC1khjC
	+je/olA7d/pV3yLBM/0HSPS4aZPssPwlCNwOcbQjB8Q4WjZATfmqXedpTm9OetU4lOMwAq8oERU
	UZ23kGquaTCZ+UEG3vwq3xV9SN5YdHLoq9fh8OKVu62dk5hjAoTCTB8W02CjtN3Fxy0pAjqIZk9
	qiSWeexK7UefkejKk/jqocrV6ud8vrAl9JgV3Fq4=
X-Received: by 2002:a17:90b:4c0b:b0:3b4:12a9:2e1 with SMTP id 98e67ed59e1d1-3b41c931d36mr33067197a91.33.1796014464706;
        Sun, 29 Nov 2026 20:54:24 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:24 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	stable+noautosel@kernel.org
Subject: [PATCH 1/2] zram: avoid rollback UAF in zcomp_cpu_up_prepare()
Date: Mon, 30 Nov 2026 13:43:38 +0900
Message-ID: <20261130045410.68479-2-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130045410.68479-1-senozhatsky@chromium.org>
References: <20261130045410.68479-1-senozhatsky@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: uye54pfb6tf8qxn6c1hwsd1immkxgcux
X-Rspamd-Queue-Id: 1F5C280002
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796014465-679564
X-HE-Meta: U2FsdGVkX18rSH+nRiR7SijiaWg+uohwYrzKVJ+EY57iyAJe8yvHA77ZGD2ay5K7vJEMvEzk6GwIQxdELOKYqQ48NmQGFo2+QbwJFGNlPs2vFT/T2f19jpkHF1VIE7IS0jYfq79IJLjujCn9B4JcsWswRdBOEJMUpPEBD6MRKPInIIRYTz9IRUkz250bWwBdGU+7r5ehFP1dGHEXtmDD2sH8tUKDNLSLpbwStEeO6j4U3/6hbJ7nTmXXq7VMukHvUqJPjh5rgA2Zy1nEnxVjriif1OP6IPlsTHb9w/APQbjjH1CJeak2hcuqMjqpeRfLO36rTUX8MVDzUMqE2xaPbmoQT3ctoUh7q0oIdWiCrI/11RXrxQH0+Wc+QXlsVzLzZ3WV0vCWMMBB+PdXf7ca/O4ewLul0uM93wPs+8C7d40SkeGX7tE/qA1CsOmY4uOI8F29oAPus/1gQCP1Dj8RYNdq9ftxLfotW0bVRRI61MVEzaXyQ+SJ24ZgfhGRGS+9I6MJOwXhRVmZNWB00OSqo6TlQewpaNlHSFHiil1Dq5oBonmFgfRtgtc9YOFHWSsPstTFDDsWDBhQ/xg+5AkHEMJU9JKjHbJejLbUuvJgx53BtBLKhEH+Q7oIHaw2FKYGIWPN+zR9PXyikcvD4VuYr6h/f6VSs1F34AIEMRBZQnpzvneyUm/GZC2YQ7djkgX7jPU97CatmovnWJme5r6ja/2hBB8QM73X5tXmt9EVxpR/sIPk7XasyO1MYwW2e+UHVh6vynla2b0A37TlTsPzMjwyD4Nd/ldz63cCJEvI9jTIPPPeGCr1i4UflxrmNlyUHjOC3vzaMFcRuN86WKCRMZzZBSrIyS1cce0aAkRQzcpwCqhc2Rpfo9TMUCqJ/zR2K51DxhWWRFiLBiAxxFpU4Xs0g1sMGrKtZV6Swr4hRArhkyYci4OVmJ0ByV92WXbOrlVKRhcdAptmfrDeeUI
 fNdMGR5R
 iyroOZ8hzIlSFmEM767P8ydbPF/brIuI/dkRtax+6Msh8PhE9ZcMY8ePY9JKERalWCUeW1gznyjZua89/tgxHBaMft34bgJVVJl8c0UpyxLR+58oVqElVwzGkOPe6QuE5YS1Mp/Ab0g8hoMabBJaKW0TnKAHMkiQaVj9JTOiUt8RoSqa3nWShvML+3euQDz0ATghbmGnK7xbZzRh4GxKOpkF/q/es2yMTIcHowdiRcm5w64UuysDqvuYB4v8sW3sW7vIizlyO7HIQfxEvxQqctjqrjTbM0TJ3dQ9evaoqjZWyRFZH1iHVfibTh0EcSC6DfBQduQZ8ANZR3rSlxLc24NKMFCQ1BKZzWbhKYBGAaeW3zCIkWJNTQPif6owVPfmT98iA9XSUepLYHSIK2S2uxgOcpL6nA4jAKy2IGXeRRIXOLkjHqL681PQITbWCSZVZhNlXvdv2RxIaCPgXfFmnbz7NurW11ZnQ4l/da1xuILMInL9qn4E21Aatair5X9SssxZxuDuImUp+CWMjdxr2PyqNjELsnUfbfdKHAtu83iJpw5g5gUCsljCT3GAzLINr8keW1Ksql7junZMY8l76Kx9wjhsSroQBudfFg/dLnwJTr/JYUqQ659V93tP29/MlSXbwUyPnB3hUCid1WZV6piOy/sTMtp4yItZHPfjNwWQ10qX+6KjUlMof9g37rzzshBmjAeCLeSX+6fevqnkZKyeMYg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A task on CPU1 can grab CPU1's per-CPU compression stream pointer via
raw_cpu_ptr() and get preempted before taking cstrm->lock.  If CPU1 goes
offline, the task is migrated to another CPU while still holding its
pointer to CPU1's cstrm, and zcomp_cpu_dead() destroys that stream under
its lock.  When CPU1 starts coming back online, the task can resume on
that other CPU and acquire CPU1's cstrm->lock while
zcomp_cpu_up_prepare() is still rebuilding CPU1's streams.

Currently zcomp_cpu_up_prepare() sets cstrm->buffer before calling
zcomp_dstrm_init().  If the resumed writer acquires cstrm->lock, sees
cstrm->buffer != NULL and starts compressing, and zcomp_dstrm_init()
then fails, the rollback calls zcomp_cstrm_free() without cstrm->lock,
freeing ->ctx and ->buffer under the active writer.

Splitting zcomp into separate R/W streams widened this window: before
that, the rollback could only follow a failed ->local_copy allocation in
zcomp_strm_init().

Move the buffer vzalloc() calls out of zcomp_{c,d}strm_init() (renamed
to zcomp_{c,d}strm_ctx_init(), paired with zcomp_{c,d}strm_ctx_free())
into zcomp_cpu_up_prepare() and zcomp_init().  Because ->buffer and
->local_copy remain NULL and untouched on the error paths, nothing reads
->ctx and rollback never races with a resumed writer.

Fixes: 2efa9e9eb4db ("zram: permit preemption with active compression stream")
Cc: <stable+noautosel@kernel.org> # depends on the zram R/W stream split, not in stable trees
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 83 +++++++++++++++++++++++++-------------
 1 file changed, 56 insertions(+), 27 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index ad8c7dc73922..365845af465f 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -45,16 +45,21 @@ static const struct zcomp_ops *backends[] = {
 	NULL
 };
 
-static void zcomp_cstrm_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+static void zcomp_cstrm_ctx_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 {
 	if (comp->ops->destroy_cctx)
 		comp->ops->destroy_cctx(&zstrm->ctx);
+	zstrm->ctx.context = NULL;
+}
+
+static void zcomp_cstrm_free(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+{
+	zcomp_cstrm_ctx_free(comp, zstrm);
 	vfree(zstrm->buffer);
 	zstrm->buffer = NULL;
-	zstrm->ctx.context = NULL;
 }
 
-static int zcomp_cstrm_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
+static int zcomp_cstrm_ctx_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 {
 	int ret;
 
@@ -67,28 +72,24 @@ static int zcomp_cstrm_init(struct zcomp *comp, struct zcomp_cstrm *zstrm)
 		}
 	}
 
-	/*
-	 * allocate 2 pages. 1 for compressed data, plus 1 extra for the
-	 * case when compressed size is larger than the original one
-	 */
-	zstrm->buffer = vzalloc(2 * PAGE_SIZE);
-	if (!zstrm->buffer) {
-		zcomp_cstrm_free(comp, zstrm);
-		return -ENOMEM;
-	}
 	return 0;
 }
 
-static void zcomp_dstrm_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+static void zcomp_dstrm_ctx_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 {
 	if (comp->ops->destroy_dctx)
 		comp->ops->destroy_dctx(&zstrm->ctx);
+	zstrm->ctx.context = NULL;
+}
+
+static void zcomp_dstrm_free(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+{
+	zcomp_dstrm_ctx_free(comp, zstrm);
 	vfree(zstrm->local_copy);
 	zstrm->local_copy = NULL;
-	zstrm->ctx.context = NULL;
 }
 
-static int zcomp_dstrm_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
+static int zcomp_dstrm_ctx_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 {
 	int ret;
 
@@ -101,11 +102,6 @@ static int zcomp_dstrm_init(struct zcomp *comp, struct zcomp_dstrm *zstrm)
 		}
 	}
 
-	zstrm->local_copy = vzalloc(PAGE_SIZE);
-	if (!zstrm->local_copy) {
-		zcomp_dstrm_free(comp, zstrm);
-		return -ENOMEM;
-	}
 	return 0;
 }
 
@@ -333,27 +329,55 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 	struct zcomp *comp = hlist_entry(node, struct zcomp, node);
 	struct zcomp_cstrm *cstrm = NULL;
 	struct zcomp_dstrm *dstrm;
+	void *buffer = NULL, *local_copy;
 	int ret;
 
 	if (comp->cstream) {
 		cstrm = per_cpu_ptr(comp->cstream, cpu);
-		ret = zcomp_cstrm_init(comp, cstrm);
+		ret = zcomp_cstrm_ctx_init(comp, cstrm);
 		if (ret) {
 			pr_err("Can't allocate a compression stream\n");
 			return ret;
 		}
+
+		/*
+		 * allocate 2 pages. 1 for compressed data, plus 1 extra for
+		 * the case when compressed size is larger than the original
+		 * one
+		 */
+		buffer = vzalloc(2 * PAGE_SIZE);
+		if (!buffer) {
+			zcomp_cstrm_ctx_free(comp, cstrm);
+			return -ENOMEM;
+		}
 	}
 
 	dstrm = per_cpu_ptr(comp->dstream, cpu);
-	ret = zcomp_dstrm_init(comp, dstrm);
+	ret = zcomp_dstrm_ctx_init(comp, dstrm);
 	if (ret) {
 		pr_err("Can't allocate a decompression stream\n");
-		if (cstrm)
-			zcomp_cstrm_free(comp, cstrm);
-		return ret;
+		goto err;
+	}
+
+	local_copy = vzalloc(PAGE_SIZE);
+	if (!local_copy) {
+		zcomp_dstrm_ctx_free(comp, dstrm);
+		ret = -ENOMEM;
+		goto err;
 	}
 
+	if (cstrm)
+		cstrm->buffer = buffer;
+	dstrm->local_copy = local_copy;
+
 	return 0;
+
+err:
+	if (cstrm) {
+		vfree(buffer);
+		zcomp_cstrm_ctx_free(comp, cstrm);
+	}
+	return ret;
 }
 
 int zcomp_cpu_dead(unsigned int cpu, struct hlist_node *node)
@@ -394,13 +418,18 @@ static int zcomp_init(struct zcomp *comp, struct zcomp_params *params,
 			goto cleanup;
 		}
 		mutex_init(&comp->recomp_cstream->lock);
-		ret = zcomp_cstrm_init(comp, comp->recomp_cstream);
+		ret = zcomp_cstrm_ctx_init(comp, comp->recomp_cstream);
 		if (ret) {
-			/* zcomp_cstrm_init() cleans up after itself */
+			/* zcomp_cstrm_ctx_init() cleans up after itself */
 			kfree(comp->recomp_cstream);
 			comp->recomp_cstream = NULL;
 			goto cleanup;
 		}
+		comp->recomp_cstream->buffer = vzalloc(2 * PAGE_SIZE);
+		if (!comp->recomp_cstream->buffer) {
+			ret = -ENOMEM;
+			goto cleanup;
+		}
 	} else {
 		comp->cstream = alloc_percpu(struct zcomp_cstrm);
 		if (!comp->cstream) {
-- 
2.56.1.839.g22a8290db9-goog


