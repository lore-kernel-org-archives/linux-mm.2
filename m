Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 952AD606A336
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfSslBUA
Received: by kanga.kvack.org (Postfix)
	id EE3906B061A; Fri, 18 Dec 2026 13:10:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E46FD6B061C; Fri, 18 Dec 2026 13:10:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D5EA86B061D; Fri, 18 Dec 2026 13:10:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id A1F266B061A
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:10:02 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 195451207E8
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:02 +0000 (UTC)
X-FDA: 85557892644.05.6F73355
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	by imf02.hostedemail.com (Postfix) with ESMTP id 41B5080011
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:00 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JfSslBUA;
	spf=pass (imf02.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617400;
	b=KQpGzD/RS/ZYAUxyrSzZq0Io+Z3DJyI8eypVH8yyhv5CncqCfo5dulSgzNVH5RQ2sdMAY+
	Vo3fuB0d3K5ELlFZiMCNIhVNcyS37wVQ/4d3iAwoO2IninH6w1ger+IFaTTyP2UPf3PFiE
	Ejpbky+IKpF69RYvxtU74tY8PxotTaI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617400;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
	b=ZWbeQB/9vBcPSttiqiGzkNjhoZeRhJxrNmwGtl5tn/1Pp+spihov+5HBauOyRyww5c2B2r
	3thof4XMtMhwvFpsGb7HfoVqYaJyzbD9qHnnVMIi5cQFawfa1oLMEdaOqBE/XjaNVo14ws
	1vtvhlbivuXcMOz2HjAY5wJh+r0hTCc=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=JfSslBUA;
	spf=pass (imf02.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.173 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5364d86f7f0so27226801cf.1
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617399; x=1798222199; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=JfSslBUAhYPLKiqyMgxy1Kq+Gbzq7c0a60gnJEfEQe14ItKMkgbhob1YzhUNZmPBRC
         +XoEw/Tg6sT4FiY+tMoj2/Y1l8EXnkP38kywVrb/WOVEKQ0fCBYz5FhpVJ2n98MMgY0V
         vUbg4y2NKichuWzYMERpUztnuZrCZbIEAJm1ogZ6MhjdX7qCZ7AfHVIlFF3TbpjcQ6xK
         2mBwxUGQTxBXOY7gENjCjve7TBnbPHjCNEQ1zaWGObvMOcwjs16+zR1QBRvbVktIagt/
         1d0z8p0kWijsf0s16yqolPv1t8x/wjXSwB4R25mwSRjsAN2pzZAsV1E1N7xQnADcr4uT
         K1Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617399; x=1798222199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=go+3+CwteY12dU4Da/1nbeyawYT8M01IA3PlguOClb0=;
        b=npnHScr+DS0YgYf95yAY+nN1ynMgQEshDwS0iYnlwGDhTxAOMMSEq9oVtGtzhy3ZN0
         G9JhY65HCB4QZLWp4yMWQ+nhiRKSxuL/boUbDPF6i54WoOuuMpRonEhQK+tqDueaImPY
         kIrB65tfCqhJlMItfIw0Kjp4zsuk7Og+zMuGBGFxZufAX4lEK6n2f/YYxF5zsZymQ2FH
         vMJ0j3/q1Zqj2hQLwtRPtF44wjIOIfcrGJCm+5ZqcMO1x2HlYU6H8MPsrDJjh3v2auxB
         nEjTWLxMftGEyWT0hoqRgQrfQoeoOyUbcz7vXXK9VyH3xv2iRagA+V9i9usTmUsrO96+
         TfTA==
X-Forwarded-Encrypted: i=1; AL+hErF9pMKgbovxC8sSMU78nDfglr5f1GYqR9Ca3a3z20VFY3TyYLV2+5Ks5ZwHlZcAoOohmC1KTY1X3A==@kvack.org
X-Gm-Message-State: AB4q+uGAQAQ/EDnIfPpXRzJekZ//9uk3zj0k/3P3VGqa3L1TrCHurnp7
	y8dtCOx46Z8nC2KMs2JujmHtTFvgVjOMbpCOkJr26KOJhGOAwk8EDQRX
X-Gm-Gg: AZFdTZdegqRqWqo9vrsXTV7jW7yHkNVAiDQopxk5aHJ6gvnurfB/4trkvrMtFmrpBO7
	MHZ06DOqsSHvjeVrQ+MuIlvc7QfadUu7Dy8Xar4PrmSmgPra9DzzfgchEjWMJwDgHYPTL73nzDj
	N9Il1VcAg3aHFUplvoW09s8ZyqHwwLNIgarLXY7V3vXJ8EKDS0sbPqYfB7gNTpTC/VCp3d4aACi
	RXCaFQ5E+bRaQqPONyBIXq45RBTBWJhAF8I3tJb8dtNAv6hlYQt5Dy9ppm2dpxbuoArNQi+U+lM
	JDxD0hmA/SEGn78PNPAWIGRC5hcXabwg0VjaNbUIjj2qbvsGaJBQhutcnw9beG3EVi7m/XdT2GM
	PwowW0RdsXHVvTyA2acjwV6AvPJCrE0M6cf9LxIDKEa72glgBB22DNe+ezO8pXnZ8Yu8Wieep1f
	mfEiISuSy8cfIie0bpbHIPxL/6sL4sNZvJohNXK8D1nu2helqmkVq/cBfEw0qotnxSnEktY1gl9
	E26yBCC+47OnMCYpYgr0Sd7gkZ8rv7FoUdk3Z05FWgALiIsDPBawmnWwsF3l0ve91IFPUT6XJiq
	N8IO+ImuKM7VY5IAaeaTMYkYHz8WqIVry/grVbOTqt+c4kcm4t9krXhje0DP8F/KedbmDZ1+Zx/
	MgjEw61ixkHrpEnEvXVKjWM2nKg==
X-Received: by 2002:ac8:5e4d:0:b0:55d:876:8691 with SMTP id d75a77b69052e-56050865ec4mr121394021cf.4.1797617399232;
        Fri, 18 Dec 2026 10:09:59 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm74671441cf.19.2026.12.18.10.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:58 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/6] ext2: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:43 +0300
Message-ID: <20261218180946.77-4-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 41B5080011
X-Stat-Signature: 4t1kd3pqrfutbmkf99za91eeyrng1s78
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797617400-593179
X-HE-Meta: U2FsdGVkX1+k/Ahmx/Cb6pvtQaUXa+EiP0yYMKA9SYjjJII2Tvffmf03jBCjIhxDnJbZEEcCKPDPBy+1CPQlz1UO/Cm6P2OnLjPfrKS07VcVOPmmxj5SCr7OxLfoF0uFeIs1UD1sKesC2XXvKOcfyll6vx+5yajII1GqKgHSZQDuf4s975U+HkCz9xRccwRVX5TrLkHdtjTXRAaF7Nd6vEk2KVlDQAe2FGju+suF3FxqvrXfI6YGvV29MQoN6MuOsfY94r3LvVHjfN0IscckeYkmeFQRq4GNwZTLZ9u6Ox8dXjacKX44ef2x3HVDaucP901pUdDXdyya+M+SVamiSAkKqo8slCxuEcMKbfDEWbB/O6yZUsMyhe6Majw29p3md81JisYSw8OBTie4n79v0WlkV5LGJI24BspB3rPoia+FbFbf/CW/STobp81m9g1eGu93prQrkl1GiwAokJtkY4r1BMI78DMNZ6Uq0oMVgeYRYUVi8Y9xDqG0CDAi7yzquKckwGRqiOpD9nOVDYo00tS0hC9gGD+t8ghNuia0T6zIeGg/wf2mc7F5XkZQd3ErnGQpyJ2t37I0m7c0D/MZq+n8IEoWlYBLXg670i0TSWSWOQNefqmoCMBHu7GshB78Jl4rFQMcPFIJHpeQAPbCmi4K8KDfvZrjgfGzOexqKIOnhwjYtk95HUDtVwIphqoc5dAT3/FDWhp6WEdX1yarb6uOm6mUKRNKDNdsYqnx28No4/T8KutITCygnAs/vjJO9LBFsF2O3l1bFNtnNR1GH81XZyfx8kb9Aee3X79Dn2qoBqjnB9nDu9EWSohRFmnGyCWea49PrtjVVEVeLWDW5PkrF/Yb2MpZfqgxyDkv5wJvv4blZdqxW6Ez9VppmtDlH2M70At7wLBsIfD5/j0Ty7Xd+FyKYdk2oK5OEyqRWfOBuWCCN7nwtRCgUSTD4Y7YD18lKbQQVthXO2YOOYD
 m+FcsAgQ
 olH0KNOxJN5BUs6z47w2sYw5TtZ/FP+lMQjp2t6VTFqzmIw73zs13eEHHBXYMzRxb6a09oqrkqmPeNXcEqd9TrRF8KRTd4bImoEnqUnhnN3ENBUTWBqxrKH+VbuLmD2PL0yFSLHTcqXCvHutstqajvrAIh8ap35H5QwcOxQyTE8CXXS8BckbeBrcnR/AbR2v0d4kaICyce0lmuT5D6dY85do/5c95+Yz92OuvsgoDtR+S0g94/8Fw+3U2g+3r2yPohMokzPuPh52+2w5Y8jKdNgtQOk4NXD817FzN7otdq/u6JX2koik/ru71cTvf9fRS3ruaRB0AOiW+0RbXTO9qGsuDLft4pClfms1DF8ePx8XzBenB5hnWTK6f9Z4S4xQ5Ip916M9RpMm5cnUYJHauHOVjMjyKUrgJEgxK9b5kohTgIjSYWiPZcTIEOwMlQ4zhMmCkZGIc1U8RVhclWuLezaS/iv/IqSCvC4sxNNQ3z+aB7BY6eU3eniZ9RTA3DU2UjqxP9WZ51xmQ3XEb0Lj++XrjU/KzRD0JhrwmSWEzige7eVsNYlSXpFKGiQqxXp3MAgWXbhRpDLemELlTFJ4gIaDPholfmXf3V/RbT0M/s4Q9lvP/eQwWOlEhOtPHkEMtW2Pdu0sz+mSSWhY48qgkBUyEx289NdVK/rDjTW0r31sdJ5tMdHpNIuFgmfGMN9eTS32Hl+SRL61H64QPLt7ZOLFKamz5/ATKh/D4rGOQCDsqq6gXISbh5O43Ercc7vX1H24Cxso4xD5XZazDaEbUodaMGQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset and
use folio_pos(folio) + offset for the readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 5de32c221a83..7bb97035a895 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -289,7 +291,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0


