Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8664606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 18:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/ehxxMc
Received: by kanga.kvack.org (Postfix)
	id 769856B061C; Fri, 18 Dec 2026 13:10:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CBDA6B061E; Fri, 18 Dec 2026 13:10:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5E1EE6B061F; Fri, 18 Dec 2026 13:10:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C5CB36B061C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 13:10:05 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 020D816079C
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:04 +0000 (UTC)
X-FDA: 85557892770.20.3A03459
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0CC7C1C001D
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 18:10:02 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="t/ehxxMc";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797617403;
	b=DOy8JQHAicUgGSf4KiyEzbIYxvSoLeOUsYxwffwLGXilFKcJp/xuAHT3uJY4DFM7Lh0GA/
	Z6beqbYPdqgLD8JlKi95NhdsUal39Nf2dZ4C2p/vQp9CGRhJ/D4OC7tXimwmZaV8uRfWms
	Krcl4VtJk0tegA3DCN3hTK6JXS6buZQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797617403;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
	b=yp6eXfGMO0cM12y2yD6vx+aDjoWMAor3Yo+KxsqkLlz6PzYh5uwLrKsf25JBI7Lq1s9sY8
	K8lIbtiCUmf5s7bgVTu8NcUpsDlBgUH+2TAxtRwfequmT/LF1xSAVhoxTkSol+xrZUfzbv
	z3WItrS28Y/pcYm6PXFoTUx+W6sm7s8=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="t/ehxxMc";
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf18.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.177 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55eafee7931so30810781cf.3
        for <linux-mm@kvack.org>; Fri, 18 Dec 2026 10:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617402; x=1798222202; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=t/ehxxMc08x93UuMwIWBNdWmXMjcOv/kozlVRvyYLD5N+2NWLAnrfcJu2zu/VjvJcd
         pVR5FxXAVYASulESt8H2aC+D9AYGbRVg18/ROpBt8HOKdzBOhbKMl76kzsVPqQoWpEd5
         i3g9VTU0eojxzgjdGc9rs3QvkW7bUk6uc3f9HPoKfe8XOnftR5tpYI/f4KwtX28RNABQ
         PS/wc9vAmxxLjwBmtRJX5VL/24S7wzX0N1cRhNtJfdnG0R6WInc/e5FwkO5tcy/TAKV9
         uMKMbAiET4hIL6iPtDxWN0/3lbj+V/beCmc9kt8AWgMI5HY9h6CsnU4EQuy1TgtoVIqA
         c0Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617402; x=1798222202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HNpR4cQ+SfalxcmjI7xYwdzjilhLMfo25QZpyApIBjA=;
        b=K+nWAaeEI6tDP/BEsuhP4/svXbQlhJ5YZfHHPfalN8oO5SowWBDTJFX6ugMY1cOsVC
         YI+PM2WbbUtV5WEAm/8K4X3Xvc2XyYRnwZOgpYTOLvd2BCQ6FrB3Pcj8Cloae2ERMlsa
         6GoaMinoOKnOPEWFF4jPDAtzSUV6ulIMHlPmdd9vVUapRXeCttLF+YWSsFN5LZVgdfIl
         uF6/u1j4dbYaVWpEStL8C1Z/drXufxCrlOdUdnKSgXTht18SQWWWM7fLdFAv6JAtRmGJ
         C1/m7DAti1Chm/4ombCbwdJbHimVtcqGp0g3kNvRxTQHDCssEKaDWf8tfAor+lnSdX9L
         J9Qg==
X-Forwarded-Encrypted: i=1; AL+hErHcPLHp71EOVTDrlShiccBcJmgUGVv6S/NNs1firLfhqmXEPKx0yjLBtRf2FY1vVd9AhtPKJwe5wA==@kvack.org
X-Gm-Message-State: AB4q+uFR6Ocq7ypHlA3BxMSlskn4hurbgOKDXNJlfj5h7JuCmg9941dI
	A9YmONAwzhOsijteYyqPPxJ8jaN9i5AVgHY5By9j6E83r9COKd9HdA00
X-Gm-Gg: AZFdTZdfossqe/rz1GGLX4Zu5rgWaXoNjdCubfZ38QuIqAxETH//NViv4V1aq85Vhok
	XFqCbacU1TDNdjMQ0cCpZTExrA94tVcmMFij2Uz0NHMRuyASFOiAiz/0YBfL+NOABOU7Ya9aU3a
	ia6q9OmlLkxYkxNekfUflrW9iM0ZSGgh66u9LYQELipk1rVRhnlnEFsynUzcn0KV3oDq9rfAX4Q
	SCHH8mce9XuYNiyW5SzfdIBYXAZLnDL7wmoSkBDFN5Hcgiyy9u6ecbrqNGyxaHFn7pU5mSzoTbi
	+UicEEID6QnQtFfSnEAV2ibDLIBr2Ov9GEA2OlJKW33zHUwkblfasyaHO4ricsyFl5uI/CthsVZ
	vqFODEzabis+xAXTFpyTuGwxgGoSFyyRP2vlpKG5IA4ovVMAKxjQmQMu/F4cbk9adJ6rH6sP8Oy
	2y2ZsvsXH0eVawaQb5r6g7C/sabCmAbf9cG5aPMs19vgjxJhCB77FXg9ODD4gM54tzR5lFGTHS8
	D1ZYQpRCuocfMBZ7tPlP5X+DlgmLwLOf4rr7W2Ps9LfbnxHqpJV+jgePny/90hYUO4LRAux9rOK
	I9w/dGEtZOfdA8jidWOJjapyo/AxDOsI7/o+Tsm0aqtWo5nwePkng940HlY0/d9sua2JnFpzAdL
	8WITEWFP1Yp04SauqKdBeTEjXjA==
X-Received: by 2002:a05:622a:413:b0:560:2e99:1d92 with SMTP id d75a77b69052e-560508e452bmr117358141cf.1.1797617402178;
        Fri, 18 Dec 2026 10:10:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09cb26sm75726571cf.13.2026.12.18.10.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:01 -0800 (PST)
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
Subject: [PATCH 4/6] ext2: reject directory growth beyond 32-bit size limit
Date: Fri, 18 Dec 2026 21:09:44 +0300
Message-ID: <20261218180946.77-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: dq346krtkqqucxfbz4i6jmy9tacwpuds
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0CC7C1C001D
X-HE-Tag: 1797617402-615223
X-HE-Meta: U2FsdGVkX1/cc0z15M+flPOu0gUhk5IvBZzKEu2KkiRhLQbJu4el8dMR1qphbLJvR7dFTly8X2qg4X4iyOvKDRfXZEyjgtVpuDy/4Ul99NInxPjvxVuneq3ohKhrmwWDKbGSnHVRuKiEHuy7H5LoURRVEA8ZlygvBXa/aKOKmQneQ6H3SIoVmR0YN0DfdyIaBEvJ3MejEpmyLPv4xRF6EBbpSMd62tMlGkn8e6/10h+7hKS4LAsp3VsuxmEjIvfhRCvP+i+1VK/VMMBzw83ctqkVL8JKxvu3Vpd3bgfMGUUG/V94EM0/FjJq+OiOGtgMPS7hkryCwxGbxBIuklaoIfnpLcKydIr145LXc0bEQai+bKLAhrlXjNeJUFcvjT20pcphc82haQcYd+iC0B2VvfekCJRus0x4dd66zCAlFJ6CONz2OXb5M7pRVMBdOukECzp5i7PT1eitklzCG7HGvs+LpJPFrLsgB+QACTlir9LEgGbyldX8UTEXS+f7n3SmAH/b4BvS6g4plipvvQIWDWfWoKS+ilcKeI9pVue7CRofum3chK49JSJdiv904B6ZDxt4oxJeO/Wx2BkCTJg0WcbQW1blST9m1CW2GVq6sCp34heknzb+sMXIkFmMxgrGMe5Yaz+cU21wubk1Vj/h2HhVX+ggEU4REvIQTl3tlnERVQYdySuH7ENWpnAoeMlWcOCGjHZb4YweER29p+Y63NxZleGlzRsJ46CYfqcCKxj917O9ElOVuQMZxZuGVkEfRgRIgAxdSh8+4vtn9qI7TyYikXcviWGT4YoyYseYAD8CH5PlyLGEnD4U7zMonj7l6Mcq7DFLD/QOA/Enc4Fd68lvFJ8ZkXy+RuHh5dIHUpLtdkbzv+PXXQJGcB8O+6pl27ZzTBB66YSEP8+HKmm0lPpdmt/V+0I4M/vXe03ylY4GxRaGW/7IQK1mwXOyY2GHV9jLeQW2+gwcgxu6K5u
 vMBiMVQl
 S+mtY9LSs0QvWanwJfWUlUOFVqEnUmh0AdLw77dZaYGf7LnY4pjcIV9bk+RoVHezd5ZVxkW+Wo/kvhMlgHGEGY2cxu8n5WSK43OmrYtzja0flskB/lPMAmLCXtIt4cwj7AZVHR8ZTGzd54c97oimY4J/5UXqKyvv2hXBfilHg5nhgQtGyadUP/wPrpZlKpzpipVf/liPh5vrF+sCGWPYTWhpgjf52IE2VFHvvlcrRioegDl72gQtMYtf2YbkjIv/ifnzVH+OcJ5ggZpv9LBjW+1VK20xEk+PCaKwjvaF3IwE/bOKfrGtPAhX20w0ldhfgVW0I8u2qAtbT3RtN3NKVtcR1BAXobEvAreokAf8XWuWuyCbkUlBlcLMPz3eSsJb1lHg0k9D6GnB7PzPWoSmQXQUrExB62A+DHzDZb4wO89EuokA1BDnGPdsVzwUMFG7OpYTmZrD5aD6/epdw6E1B+8Ydj1/jRRyBQ68E2EmoWOZ3ZexxYOP8VtgHXegGNODt/idSA2KjLizlAsHwUCzmZ08ioarlhP9NOIEV4D/GNYEm5DwkdM7JRDPAVJ/gBtghRkTGrLITf1llSaOkAC7PRpnY1UtkGNTnQcR2TIfCmNuiNbK5yvCVV3kOHfqHD3HrEDVsB8IUasfXFJvhwylHZ2ftO5aGWjWub2OgyBZaMKA8ReXFAsI/whAy6DMrYg4AWE9rxk62Ie7bqM3exIbe5lL0RyK3DdlpJEjqxvkNs/Y3iJ/yVPxLSnuGJFzN2Z+78ymRIUTbYkdgXbQEepLf4OPrjw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index 7bb97035a895..a20522ade0b3 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -511,6 +511,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size + chunk_size > U32_MAX) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0


