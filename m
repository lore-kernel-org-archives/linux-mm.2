Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4F65D606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 05:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z8Y0EQdc
Received: by kanga.kvack.org (Postfix)
	id BEC5E6B05B4; Tue,  1 Dec 2026 00:37:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B9D0E6B05B6; Tue,  1 Dec 2026 00:37:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB33C6B05B7; Tue,  1 Dec 2026 00:37:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5062C6B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 00:37:32 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id AC3A5140D3F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:31 +0000 (UTC)
X-FDA: 85494306702.05.6F60C59
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	by imf03.hostedemail.com (Postfix) with ESMTP id D2F3720009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:37:29 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=z8Y0EQdc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796103449;
	b=4bCwPTKMDFACCTydfxCafP9xpnV5RMh4Qvo837rp04kAx9gmUrtVQA2hFSb1oeY89Vp3HM
	ze3dZJAezY4FKKAKQjA9elGK04Phkj4SsOJ3yVknw6Iv4hD1AJIroW1Y0ZD0b4wDQccgr3
	CavVIjTSK3doM7IrmD0aYC4wk6Uak1s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796103449;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VGN79CrVj/5MA78Rxo0gdF+3UeZKHl0uPZOQLvC51jY=;
	b=w0BnXmaSiTOUAuNbo9ZVhyS8/kHXYx49MNM+ZEvekd03IXflSpuE2wbumh+IQsw1//O4t9
	UIO1iooXz4eE/G5x2sXLzXoZP1bmdXKtpczBDWMDU+gqbHOIHAWzyR+muWefl0ZvU+SrlZ
	XDoku9ZRBV4RijbdPZGQ5LRA2/F3jho=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=z8Y0EQdc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf03.hostedemail.com: domain of kanchanapsridhar2026@gmail.com designates 74.125.82.53 as permitted sender) smtp.mailfrom=kanchanapsridhar2026@gmail.com
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2761c69fbso18969238c88.0
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 21:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103449; x=1796708249; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VGN79CrVj/5MA78Rxo0gdF+3UeZKHl0uPZOQLvC51jY=;
        b=z8Y0EQdcHntsNqtbNG+cq89mYZuqIeXJDb3VGc9dE+JwHafZV42/57QntWPnfqLCmn
         ylcr82UgbviClNY/X90D8Fis2p7VjjssD3yso/SAeEHP1OBwxnn4KW3ib/DWJF+rjW9L
         t+fIrUvZgN7mS4WDolZEbtUDwOlI88KGYVurABNgmZgWScntX/A3RwM0gdUt2RAlUrDt
         uh8BM8b9Btj4YTLNxApHmdc0eaut6UH5tOBm9OVBpV9eLljE5pPGkG3Fg8yIr6g1NxBd
         ZC10D782gk3zIDlV6lCjr/UyA326NeuunC3e4qMb1nql8tc0+40Ze1RbOipZZnzEoIvw
         Ck3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103449; x=1796708249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGN79CrVj/5MA78Rxo0gdF+3UeZKHl0uPZOQLvC51jY=;
        b=S9YYicKR5JJ9u3Lj3Q5JxMDKA4wRzZ/UDeMThjGXQiSaHLVJ4mNHWmJm3qPyO44V6p
         EFUBGxkXbebVNka3MEeqTBNjBpsoDtxJoF5XWswsMdCX1+RgrVUfuv+MGr+ja7tUS1hc
         ETWWjLxhB3gmitcTz7cc8R71p3VfqzYsfjlVEQUIoBE0AlmTm5TwFusJFlGeNoj0TWlx
         kk3cEiRhwjyGjDQ7DZGAYgVPOgJw6d5Tgk1xMlfIZyLo3whsz/hJeYbGrjYCEQFWx1+R
         /677fmURh1EJXh1G3d4uR1Lxo0NXrbnxdps8xs7RPW1UcAeN8BD8A1Ldnm9hRiVy0tUk
         iyYA==
X-Forwarded-Encrypted: i=1; AL+hErGbAeCXO4AJBW2tbD1ttFREquu1gFpAkta/ux+KNp251RkJxgQ8MYYT8DjXhAjel/swIdTKh0Rpgg==@kvack.org
X-Gm-Message-State: APuU4Z/GFBstuNsAO/GCDQ8somcJfzz5hapavVzPlFB/gxbKAlqv58X4
	eMY/u+GkEOXwiLB1NqHOjYwdEsAOumx/FUKm1h8o5YySzuSbjholjaiy
X-Gm-Gg: AZFdTZdsrFfff6b2hEhdyj6/g5ema9lIBupOtW/OnZFMs2n1kYBaYGnV9xmRbjXPaZQ
	qpQcEtoI2S2SP4Ev4NINLidPVntJ46NNcWt34pUuUWTWFkqRV1ix0TdwmtiPITfIrbSatvAGjM9
	hWZH79yyYInY1/RkQJvZ7x/DC2PsU8IqfR96wY0ZiAiI4wKD/v6/Ef6kuMyW2oc+QTe5mRBHf4T
	m8CrQgpaousgFtq94PIUIdQX9QmU3FDMNnlWgN46KK9nGzF85VVYlUEUycfJg1Orj6V+WxYNQUe
	Gf62AUrVQUnGPa5ZYxHoXcqPWywQFTUkJhRfydEeE4aO2VDA7y52k90IXsDVmbtKQPOdeR3FZEG
	Wru/3o7Zhy449uEOzSszRSyB8ct+YdlOh6VD65RX90eyU8FNGkF5SnmeCjGYQJh2sHxeAwXqIDD
	isJhbQlpR5KtqFQT21F/F9wXc5SrHtOKqfePERJqgtaa3ycGuS4G1roUDheH+eF2MRj/ZK+abak
	UQL3wj6rS4xH1gznL9+8GWagL67ipZtqM5fZyXFOKlU8WssthDcypbruSfGm16WlIkXDOI647eM
	W1n8K3FkTwfUPaTiZjPiey5FGw80zUOmNrNAtNE8PA==
X-Received: by 2002:a05:701b:2087:20b0:1b4:fa58:9d8 with SMTP id a92af1059eb24-1b5568e76a5mr35037035c88.20.1796103448508;
        Mon, 30 Nov 2026 21:37:28 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:27 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v5 4/9] crypto: acomp - Add API to get a compression algorithm's batch-size.
Date: Mon, 30 Nov 2026 21:37:06 -0800
Message-Id: <20261201053711.8090-5-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ir5mz7jjcehfqijy87g9w78yaxjzrie7
X-Rspamd-Queue-Id: D2F3720009
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796103449-983664
X-HE-Meta: U2FsdGVkX180qYORIoFGxDV857Be/QLPNx8nhfycNiOsmQcC0d1+pxFTSuENMhwKIP4iuowbkq9EEzEyjBY3dOe2czRR+ns/OiJCh14d8dHxKpW2POjow4ZEmiPEiVLsigMe4OAerPfGqD8/wEOu9e1AcJQSHWFZokIAdYCGS0doljz5diWJrgw97QJVoujTYQS7ibn/+AV4kDsZFXu67FFoc+dq+Pp7U8ptaK62w+wy1CzGo8NkpdK+98H7cUkNxg3E9CNuZbnJb9d2VSgYqLY4WS7y727d5Jm7tF0HKTIj0cfIAoIheKZroZNjb0LZWhR3qEheD76jsFn3MGVi64uQFz+BmbPk21JMa1kMQoQJLLvSNlG0p8i5PjXWWyJnB1pRtTz4qBDuWxTpFuWgvAevO7J9wE+zZnICILWQY1dm2bE8KSDtfkYii8JHITm9LJM6j9/j8RLOy2ls8cNcion60BdWnCGtQ0wQUEPiZqcsNRXuJqlpPSrQ2w4ZABSk8ugRraRtn24J/Wl3VbZ1a/HJJymB2M0x7ICTQY97yt4FDQ1I/dJr2y0akFhLchaeYmH0GLIDjFlAZs/5BfXfL6A5Lrk2m/qnrEIFehlPe78ko6Sw3oTFSW359+CopjsQ/J4LkEp3viS6Anxf++/CiYyGksZn4GBE8Zljps4tHxIxcEdF06R5/Z6jDQ93mf2UZnZBRFx2vp2Z6u5t63ccQZHT7SR/oGKi4zFY/MDdWQ8fhHL8VnxwGugr59r0fMHanlQWbNTtMgRAqoolw8dPbHdmd0zQGT46KkxTWhYisdTW/5VqCY+EOtCZrcv4XJTMz7OCqwY7IysTa0/c5WQS98Yq2nsF/8BeOebXygbCC9vquOuOXgzRt7IidGgaX+vhk/I6XgBoH2en1jDoXXTZ/Cw+zos1h3Y8lPzT/zBEQuL+ZYG+k7ZYibfpfxDokSO8djclcthe6urnNmqM5qE
 UapePhTb
 sXYIbSC4YdH8sILE3nvFHki2ZIUQYJbUAWnqiW0u3kGRXLOZcETq9gWNpwV5aLOx4WcuWTo9b2P79djxu7/L36xn2jA/F587rSV6adKiFyN5Hr/F+QGz3Ih8myP64z/tcSZqP/pMr5tteWq7y7NyqD4gPrJEgmegqdVMpsitZfJqxcNteViUs1TvUUSvKSCV4oCTOFCYdtkT9vfzthT4GXL+ce8+Pcj9kUT/4Aye6KUPW6PkMCO0ZHmcszL8eB2m2EzM+cwwFhiky606l2jLdKye3cBoOyKV4tcJBLQRYzL0dCUO5oPPuqp15NiIJn0ya2PKPDGSMecUAV/wOKJfowLJC4annlFO8PlkVKTbmf1yAdaEaj+3646NMKP2yURT021xA9Xy2Q/m1yNoSch0c3sXq/7FPO4u0zTiMZCMmC+VveGLJek+5BGSeHgayaI9nQYOnE6oZ2viqUo/1HGWKaDCt8FphjAlCiG1eqrVggLwq7QRI/IJqy6STz+GSZ5d71XxkPFNgLLtRi5gOp14md65fw+MQdEFN9wr8+z3XfYTVb656tKKNMqXdbx+p6m0Tn6/7HrOYWtwraiL1csSkUFegPaUUaglBQ2KJzhVx8lYbJhsuIq65rx5iPjVCouUyfXZMswGNNeLHaiIq7COVebMuxg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This commit adds a @batch_size data member to struct acomp_alg.

An acomp_alg compression algorithm that supports batching of
compressions and decompressions must provide a @batch_size greater
than 1, representing the maximum batch-size that the compressor
supports, so that kernel users of crypto_acomp, such as zswap, can
allocate resources for submitting multiple compress/decompress jobs that
can be batched, and invoke batching of [de]compressions.

The new crypto_acomp_batch_size() API queries the crypto_acomp's
acomp_alg for the batch-size. If the acomp_alg has registered a
@batch_size greater than 1, this is returned. If not, a default of "1"
is returned.

zswap can invoke crypto_acomp_batch_size() to query the maximum number
of requests that can be batch [de]compressed. Based on this, zswap
can use the minimum of any zswap-specific upper limits for batch-size
and the compressor's max @batch_size, to allocate batching resources.

This enables zswap to compress/decompress multiple pages as a batch
to improve swapout/swapin performance and memory savings.

Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 crypto/acompress.c                  | 14 ++++++++++++++
 include/crypto/acompress.h          | 12 ++++++++++++
 include/crypto/internal/acompress.h |  3 +++
 3 files changed, 29 insertions(+)

diff --git a/crypto/acompress.c b/crypto/acompress.c
index fb9672ebbe69..39be26891818 100644
--- a/crypto/acompress.c
+++ b/crypto/acompress.c
@@ -338,6 +338,20 @@ int crypto_acomp_decompress(struct acomp_req *req)
 }
 EXPORT_SYMBOL_GPL(crypto_acomp_decompress);
 
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm)
+{
+	if (acomp_is_async(tfm) &&
+	    (crypto_comp_alg_common(tfm)->base.cra_type == &crypto_acomp_type)) {
+		struct acomp_alg *alg = crypto_acomp_alg(tfm);
+
+		if (alg && alg->batch_size > 1)
+			return alg->batch_size;
+	}
+
+	return 1;
+}
+EXPORT_SYMBOL_GPL(crypto_acomp_batch_size);
+
 void comp_prepare_alg(struct comp_alg_common *alg)
 {
 	struct crypto_alg *base = &alg->base;
diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 93fa02ce818b..3ce4704dc879 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -593,6 +593,18 @@ int crypto_acomp_compress(struct acomp_req *req);
  */
 int crypto_acomp_decompress(struct acomp_req *req);
 
+/**
+ * crypto_acomp_batch_size() -- Get the algorithm's batch size
+ *
+ * Function returns the algorithm's batch size for batching operations
+ *
+ * @tfm:	ACOMPRESS tfm handle allocated with crypto_alloc_acomp()
+ *
+ * Return:	@tfm's acomp_alg's @batch_size, if it has defined a
+ *		@batch_size greater than 1; else return 1.
+ */
+unsigned int crypto_acomp_batch_size(struct crypto_acomp *tfm);
+
 static inline struct acomp_req *acomp_request_on_stack_init(
 	char *buf, struct crypto_acomp *tfm)
 {
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 0c0d3fc8a9fc..2d4d302d1b3f 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -28,6 +28,8 @@
  *
  * @compress:	Function performs a compress operation
  * @decompress:	Function performs a de-compress operation
+ * @batch_size:	Maximum batch-size for batching compress/decompress
+ *		operations.
  * @init:	Initialize the cryptographic transformation object.
  *		This function is used to initialize the cryptographic
  *		transformation object. This function is called only once at
@@ -47,6 +49,7 @@
 struct acomp_alg {
 	int (*compress)(struct acomp_req *req);
 	int (*decompress)(struct acomp_req *req);
+	unsigned int batch_size;
 	int (*init)(struct crypto_acomp *tfm);
 	void (*exit)(struct crypto_acomp *tfm);
 
-- 
2.39.5


