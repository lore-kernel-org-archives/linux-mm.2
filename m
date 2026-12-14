Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4577C606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 04:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0rbEcF+
Received: by kanga.kvack.org (Postfix)
	id E5E496B05B7; Sun, 13 Dec 2026 23:19:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE0E46B05B8; Sun, 13 Dec 2026 23:19:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CCF5E6B05B9; Sun, 13 Dec 2026 23:19:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7FD5C6B05B7
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:19:44 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DDD0514019C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:43 +0000 (UTC)
X-FDA: 85541285046.24.CF3BDE8
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id 2045E40007
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:42 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N0rbEcF+;
	spf=pass (imf01.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797221982;
	b=YXDfBQXyduVvS4b/MmjMGy/jSBTyQCyjxVfqp2BIQbCFsmSqpIUQGKXwNXDTxtT/IU6MWW
	Z5JYc808I42tuflAiro4rzvXePaVrAP51ls5MGAhNhQ7TShEo3+FtLHYirwgI2rGDTVQG9
	hg3KvnvyFgrP4P0IvME06QEZ9t56WWc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797221982;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
	b=jvHxSvT68h4DHUSyLKa8q+bCXQyK8lDDxzlD/dAXCg2BYia2UWrrfV5lJjEm8xKpwYI/P7
	dzb2ZTWzynJhOi7SIwQpgQ6b1Hlib1dF9bG/1qamOrLkzyjEmHgZtWamW+WvP6NL76oHQC
	brV1bp7b3SaMmU5SOQ1TkpFbFKg5KPk=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=N0rbEcF+;
	spf=pass (imf01.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.214.172 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f04e3bf46dso23898485ad.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221981; x=1797826781; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=N0rbEcF+K93GWLKPDyu07wTosfbM/J/iHMchRUtRiSs76fJbCdz1zNFvUyo3aDYyN4
         DHtYzcEPg/6acMZ6Kn6WN1eyH9sSEXXb0l2qpw0cDi+/wRpWYLrOEdHU1Nm5gH1pqOOy
         hGFRiyAPGLMIRElWeP8qhoVlRS0hvO/DowJBl98Doh0Qjn8vemOi947PcwmFCxCoQbeP
         rCg8Onxmlbs8mJCOAftQ2500ro/dpR/UaBKrpysI8qYpr1EBQxeqlMOqnDuO+wS32qBz
         dzMCefyg1i51JG3jdVU0mkyJPUBAO4729dVGsb/thJqKaq9Jc+V1Sk+RwsMQ/yM2pzl8
         j34g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221981; x=1797826781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i7/VktU8im1JWPcR5Z+uBca0/lGlvWvco/rXCJXobcQ=;
        b=DaiSsMG2lMiOh3D+YzCsJ0+52WvDpZ6ERXTmB0L7s0LsEFx4dwocWthlNmA31mQ6yR
         GIZR/+6i2l9ydc86A97VfBaKSwAgs4qD5TFfRKlYh30lucl32+odiP7LF2c/6flXni6m
         MeZxuRlEqo9Off0CsCfQMIwXLQZ6SAo1pSHKiVYXYl3B5ZYTrCye59ingbHkwpLrq4Q6
         3jKHaVnxXiSmV9SDcH910479JgQEWrbjn5Yz8XduFFAif9y8Lljte+w5uja0ltSBraCA
         RUxt2tAguCIgvJ0QwTE63LBU9n0/IfvPeEsHDALwm4UrFde23PLcy4yc0ypSDH/cUJ4d
         QtjA==
X-Forwarded-Encrypted: i=1; AL+hErFz8DD4Z7ScnpFB4O13JyDolj6+4WR5DJuV6A9GeExFClN1Apx+ZwO5Q6Qaev2sga4/nrPhgWg7XQ==@kvack.org
X-Gm-Message-State: APuU4Z8iioa9anq0v72nYqqsB81wAGonILG8Ag4NF7eWHIUqzhWXyKy7
	+lD/MZe+Cp8MtKJMD57EJq+cu79TFXteJADuNiSEGu8f/KaUIdZebpK5
X-Gm-Gg: AZFdTZd+U2nR5y6jY40G6d701SXziSDavnkGUiT+tJg22MXR8DawPGdJ6XHsZS2ge2/
	Mh0Y6Tajdjxk4Frnx+noOGX5v5e4gVb94r3foUEDnVTfVQPIJpfanpeiNVHPF3Pn9cu/OttYgG3
	NHhBHeXB/R1Af0n1Bbw5wU2S9Nrs7yGFCj9tuTPswcY+/HyuGqYZxfFHfZVlH4nm91I5+x7chpI
	uDvtHZ19DZ5ik0FUAujcVLt4w0Yr1PhRyuZDwk5tx9oCJaagw70nvolIp+LeidhT+gEl7gEhoOv
	SaaapJzffDdF4mnclgrglHsqCocAcY+iYhjAlYuMxvb4NZp6OAV772V9VVD3UzymnB1uj5oZqPi
	1HcbtHUTgkx5SeCBohBwl+GXhEPPaooCFfDK+46o2I+6z22AbNreS0ltzgPEos7zkpHDiRB0L+2
	CwJXd2S+GaRmc3Gn3mBbNzwnDKijw3W1FCsV6oHTmLLhCk3V9nxFghjYnUwtceDJrpupofEXPlM
	oFgPS0125O+8bvBFZFSle1sqpUDssKdqOw9KG9b/cttjEvEXIaCOdz5wIMnTl52L42Go9/VW2uY
	IzQS2QVnEtN0GKQCqpgwdx+ynE3T/MLQNV99UbWCNFhLQ7tXzbYDPywVshz4q1lQI8Nl8TGcw2I
	+GnoZYD3XHpNiFUjWn+CuhPJNLIqWD8LkREMDWG7jC6rpvpReuM1RjBwb9nztnXH7sw==
X-Received: by 2002:a17:902:c40f:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f4a93e8739mr40492985ad.20.1797221980929;
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:40 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] mm: remove __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:17 +0530
Message-ID: <20261214041917.2370-3-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 2045E40007
X-Stat-Signature: 4xb6qkyy5kck7efqhm5apei6fc8cqa35
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797221982-578143
X-HE-Meta: U2FsdGVkX1+7XZkeRbFCL8uLa+5gDBf2BvcJxdBFOkcckBCQPDxVqqrzPGL3YcWzAajC7X6bDUIUiDrgWhj8WSdkw05Ac1gEN9J/XQX27SEvELeTnafCdrCwLUFBlUqtpkOGZlCEJ7rOa7kDKhE9KkpT2q1K3zvesFRZL79kM5O0HlaNaCn85quyCDnS3BPdAgekq5Y4h9f13OoS5fX7Qpw1KSs0l/EHkAgmUa40MHdiFRTM12q5pP4cBPZTSKGJ5XlTtscTO2IzE//Mq8sWyP34Rceh6tGZ/+HLMn84Cb86dojTe3gLClUelHQ/kcTMZ9MhypyN1+2ojFwNs/yj2K4FQSwTJfH/YJi7sO+UxN63zG9lmC25Ueoyspk1uzgmFw++3LI4JazDGiTyJrHvrvF6dCV77s2qNpPmyR3KvlhBGfXXC+6Cek+kP5L7Y6kxfK5EtPTUz+ztqMaKaZ3sYIOq6TxqRuNa+F1CZFVMZF96qZ3nSCkTBASsIATYQGmNF01QyPb5dYC8K5ejxy77rZItPNfpgTAXt5UrZ35zvb8QUSTzO0Rxz7GCTUEO0B7N/b8a/YyvROkqIekGfuBloI+SwMwfUnhm77U0dpprAGBUP+/904VOkrbCvkApAa5hIp+rnFHDQ9MBx9q1ySHQj+fZLUaJPbpZzNQ9vGVlgXbAQabl93f8Jmi5EGN2fBS8ndvqe7KYqGiJ+7gXmuLlextqTmL35YC3p+xa2Gl64fKEVLbzff+TCnLzXdGlf97C0YkzJSzdRZwFECtkzru8mjgd8obHyluac/61zonEeliJl3m1/wm7WBQH0/pLbV4vQIjvAvoA+QpVqiR+1B4TRqkH/jI00bUK1dS6mi1oMWl4EzOEvapMpHoL9L/gILU8Ardkqnrvpb8UKEGiw3BK2Cc2j4VTP8lR9awVgF/eCwCE+1aTTm25uiRlL32mb34OD12SoUBRLol3hgNUxhh
 JM401hoS
 0R6mwx8Ylx7wrxOwD43g2ujN9+Vbqd+qB+F7UvKTkfJDtxKIq1JmKM7fXO+dRqJwHcnWmMBKYOjt7uCMNewGS2LRBKi6FwUdhf05IAEsh/v4BlQuJqcIgqx0QwGPqSWNxXwDrHVHtVSsv7D/VzxIJtnNusaNK/tb+D0+o+M+FK4H7N3UioYsh5xqwPHlRO7OUIw7Ey3dNEt25ie8xNg8bewJbgHAuMIkZbQpuUyCQMAdOV8g63xyKOESWANX3xGbrMCrb7vMnYHk9rc04gCNwxoNxviROwi+zI+f1+CPW6e8VbTQ9Nnz4KhNux0c6+n/P2GRJJEfE0UI0PX3i46t33JMbVfhbKlmZcFxgsMZ88su51fEd2BOUvOdhboPLnZtR5aPtgs4ch0tneIgSKYLNsMSGUgDe93jyZ7eHrQXUKEJ7CgSS1F1WyK8eGqnZl/hdr2OOfJasw+vdmMHCws7JKCKcMSDUIZwicepbaemilQ0oqiz0E745+8zcDbxcFX69wUveXKB0+M4xvz53mTXM3kNeSRh0YKrkFRkECpSxZ0oJ6o0H25HwmTp4weZB2Q/0c6XPPT2Dz38GKrB5/oQyV3/neBaheNNRFM1PIrcopkX+2L5DRKrYurrs7MinHBglwEQRUofsJWZ1sHD6LKOsV/hpP3Z6KNMiHIIsMct5rAyyPWNZXsZsIyfEM+XQbZzeBy+6C6F/s5O3LCQ08LMsp0Uk/pXsrkQ2y1wx
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The last two callers of __page_cache_alloc(), in net/ceph/pagelist.c,
now use alloc_page(). Remove the function.

page_cache_alloc() went the same way in commit 3f2ae4ebd53b ("mm:
remove page_cache_alloc()").

Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 include/linux/pagemap.h | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76c14ac9ae44 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -659,11 +659,6 @@ static inline struct folio *filemap_alloc_folio_noprof(gfp_t gfp, unsigned int o
 #define filemap_alloc_folio(...)				\
 	alloc_hooks(filemap_alloc_folio_noprof(__VA_ARGS__))
 
-static inline struct page *__page_cache_alloc(gfp_t gfp)
-{
-	return &filemap_alloc_folio(gfp, 0, NULL)->page;
-}
-
 static inline gfp_t readahead_gfp_mask(struct address_space *x)
 {
 	return mapping_gfp_mask(x) | __GFP_NORETRY | __GFP_NOWARN;
-- 
2.53.0


