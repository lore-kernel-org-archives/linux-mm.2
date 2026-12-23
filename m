Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AC93606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICWUyDG/
Received: by kanga.kvack.org (Postfix)
	id DA9EC6B05B8; Wed, 23 Dec 2026 17:51:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D32AB6B05B9; Wed, 23 Dec 2026 17:51:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BFA476B05BA; Wed, 23 Dec 2026 17:51:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 25C846B05B8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:43 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 851751A0979
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:42 +0000 (UTC)
X-FDA: 85576746444.27.52A326A
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	by imf12.hostedemail.com (Postfix) with ESMTP id AF7CA4000F
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:40 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ICWUyDG/";
	spf=pass (imf12.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066300;
	b=IseRF5ZwhMGCdXqIDxr98CGyEs3DGRE+MgX2XxhHEL+e3tkxV6Rw0YXFOcGmHYpt2XL22B
	NXZbhgxMNPvXv7GviDCDnEt4I+eAWfF/b5ke9MaBU/T6OtZ8sf85gI8R9zoBfrgFzSvqYU
	ioK4eCrhiB10PdIGiBcYOkSaPDC53eg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066300;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
	b=RCcT66XKioR/KzsPNucAHawV/EpddV6254BpNv2Pg0hJWgcsob91Lry4TnbYLjBhGuO7Ca
	MDs8A0r32X04dYK2cT1ZHU4U1bAsdom336ayU7Bl6c9q8GB/XzVpqj24AshblzX/SB6/lb
	PFArjQZ4vs7+9N69ezmg5baCOgnUpSo=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="ICWUyDG/";
	spf=pass (imf12.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.160.172 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56074c14164so23414751cf.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066300; x=1798671100; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=ICWUyDG/PjVAqag5otsE7ALzXWN9huA0ucCi89yAbEY+OwoMG4LV3kMpuEAmXTeWu5
         S91SWYPLkYlvsWuUHXcTsAhccgUYObA3B5PYInv8geICu8/x0SXvjGbCsa1qhbKpZRt+
         00SVrUmvaNracX4+COtjXVoTcgJ6ca9sciFKHNlj3rk1HqMKgjj8/f+GmKUqe3ucot/Z
         KkEKkS/1UYyslPJIIcGSJDy7qyYv5UhbsKqY3u70J8wM4oNa9BZS9lfObjdyRpn+qv2l
         shSeqtlFjYj8WjQ/nPnOHPFRr3XL1i3szZJB4yIgxYoCMZ2hLfI8EkrGihJAjw+H7b9o
         hkLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066300; x=1798671100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=t63qtMlvFc+dznMD6yBJMAaZMf/TKCtSj1CHNk41HRVq7xf0zl9hPklCaAQviiUlat
         ImZJwQWwolf3N4xbDlXtRXTJMFRkxy8Nzw+ofTLfhZezHRrvbx+ofQQLtF/t78K2ofqt
         Xzh+kYCbaBijIXvno2kANBCECbQeOJ7Ca/pxUBt7VfMHgqZNMjc+5Abz78jsWWpCsMK3
         yl1Ct1xtUeC3t3uv8fNopZ7uIn7xAuhDpOEz6Scnip86P6LMswO2xVGo7UxTlb0Qa48b
         /Ve4wBRCsbIsRSt9lv4LXVIRyBr1CvJ6ZUI4b7fCe8j8EQVtYrLUpiY12vPNG2J9sq6Q
         wbLw==
X-Forwarded-Encrypted: i=1; AL+hErGwaJxZAsSGb00NyTie6MaaIQ79narxC6ou0HHe56BvmWZFDbvwq8mULVlOQjWXHxgv7uGgmfvmHg==@kvack.org
X-Gm-Message-State: AB4q+uH9smj6RrMGdGsgdh05tIF+SU9mIuZfmDR37z+8TZtj2lkmMZ43
	sOkhUu3m7PeZeUN3A77A85TyJkELCVan+5dlWVEiO7f/oPh+a84Fe2aL
X-Gm-Gg: AZFdTZdLrT/0BgsOVJ/VHkYQjCEUiexYfkgbwMITlkfNV7+390aAb9lLL9UgZDHvqz8
	sg29iOnoUf3Tfb63BlV700fTt6z79pGwVzWk3I4wq72TDkcRr0Rdm1Gsk0HJkNE+b7GqpglG51w
	PSIvghx5gZBP2hSOtHuWhSyokgxUynj9ysI8WbGj687zpDx7u2Y8upBYVDZjOcINUGgAtYNZFvf
	NhKQwvF6pw60qtAtQT92BdT2u7qAHaW671URwuA24IyaRfKg6RrrLbYlu5iUWNvS5dwm19WIUqW
	keir+JAfz0Cz374YT0B7hAc4I8liDSx1k8vT2sEgwPOvPCE7thkQCEfF8fLMl/1yemcZlSDBxVQ
	aFuigqd/eL3I9yfB8bJATX1qXm+tLJkLsz8vJocXbuZhcreOhY3qZsMvKAtsacnTnRiT2uxqRDt
	3Td0HaPlJa/w9nMo4dcSdVrE3FP+HRvsBE2Abh61TSDHuHG+u/dUQLsstZDcg8SBHwh9pz/lO8M
	QgSXl2oqAwACgYBtbkXX/aTB+CPDqqS0uAnIm+VuFx+k7mzVNkBt/BdkZ53+ykZbpELdWStfXTj
	Xi6kMO/6KLEW5wYS3QgpbA9Xl/QW4KGd1TgnxkApE8B3xnZta6txBrBtQsrRloAb2fMZQmKkLbs
	0QKe0MGUYF/wuWwvjuIaT4T5Cpg==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr121278111cf.71.1798066299856;
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm120413896d6.27.2026.12.23.14.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 06/10] ext2: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:17 +0300
Message-ID: <20261223225121.304-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AF7CA4000F
X-Rspam-User:
X-Stat-Signature: 8dko36epgx4ut6ns7eii71me7d18feew
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798066300-209262
X-HE-Meta: U2FsdGVkX1+/fkqD3MSI5pJTfVOd8hLpXqPCHiAsLNJdAP4kpOMb45+imP/EI3A5ecFrkTKhYc7fgZscdTHKl8zMYh+II9n3DbP3Q8/By5/nadwDH+ytjeNFVd2Jdg4l19w8faO/HcXV3WlMHrmovhTw4vA3wpYHKs59I2RRd4151YzwyGk6/mZmYq96UX1+GleL/QF3U9sQPc9F2/hdob1+N1cBoFcE1lnXH1dgYze8fXhK0j7ePCyQi5H5lIa5yERZukJE08YVHxTuWHMjgdWWWoK/TOqBC3H+rBkzMEI+OYZt9fpjfSVszjHagBZEVsjZ72XPdOvgmARXQG7MvVHqVmhw/IzhTKo8MKg+A6xMuF66M6MGyu1rjJPFgzSVUSZJvVSe73BBhGUzn5usa0vm8axCHXTNCngkyvshtjO5qL6ZpNBaI8P5QcxSDw/BF6QMqXLhHTSYS2L7RXLlNtS25r19eqsJm746PkZ1GW+qtygkPYls0u3N1uqcX/G5t+GeV5vPu4WSE60vRJ3ECmgvli8yN3eYJEp+lVGrjxrjrT/lR6K5x//3KrIVSCdYdXK2ZFFfQQWuZa73Xk+2GbYj4lUz8W8Nidx3jL3yh8HJaEEeDASsZDVKDENKTmzPTWxVTLGJkQc0M6UoEd3+y6IdEIkNKaqwq1GNIMOFzNfDZ9NPTEQGfO96xqYSm+7RbizKvSwVAdSTX+W+4aX35Ic1dIt8JpkwuddsyeyZ1wSclWkEIRhmNjbHHuY6Aeaqgp9Xej7ZXRZYlBzSYPqO9BUoVlcV2yKMUje9v7Tqyuh7C71burBDYraSbvm2ULS74D45gXdAQpEtwwHZa+Ziay0CnuDvSs8bdR9Oaut1d6oOYa+7f7JqrrbGwOcnchd7Tq02rs5qsbArA2/CHi2g1EumjpqzSCSDIxjNvZHfYtsAE47XDXhF4zCquL7/xcnXXiaZex77XY4FBRsWlEG
 a+xepNf+
 GCf0p2j1HEtv5K5KalfeEYw5oAdS5Bvhy6CKimE/NJpuegoMUlHAI4GKefYzWsrnCYb6r0jbYmR3pF7DGiyG4QTUlDRbxymkhA0dSw01sQ5q01zBjMiJP7WxNFhXNwiGLPmvGM8/bLgsIg62WNmlaDn7FhnAKgIm5+j9iAniSDFkrRRoW/VqqMaGE1EyCPMlQHpGARtjGtmSyr1uN62OeNN4pgxTZPrD4c7pxo1lnCIXCXeT59f65nBN5S5G2E/DL4aXGWMgTuhp2fnSsVGvR8XFGV3IpzgaDFmwLVm6E7YGtnr2PSkoQXdwFHHx/IJh0uxbRgV3g+cPxZeWd+HDVj9Vphw3yCjCw5jfVZ5ViL66ur1ScHOc0Jtc17EDFDMtnW4fiQj4aUCGH5rBZbEFT7t+/NuXEJw1wMjxajCQ3vl1UNf97ZV/m7ti3dd3Gz7RlsrJnkfkK86lnbJrJNS7daZURE+MAhrYw563MKsp4gcUlvRO4ke80bSAiMYjZVkJoJkxOqZFvdb4QErgBLgyOZhwIOoFAJgKCuOsngsCRuyikXPBTADcaG37vk265dnhTTi0TuCUtbu6z5x1/LkIWQHWiovMzj5U76AoUTLBaKbAGteAbx8w2RHPNPlALzeVn0d4JVmDjlTLNxWvdXm9i0zsdToPejn3cLIn7/olVSw4VSEvV3UfJVKw45XSCmSWA8L/EBj+MQnGqr+atUa/YDJQN7yI8FLaefqpD0mJTSgYGV2oc4Dx+aNjAij3YCT8zVu9n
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
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index de6d95d8113e..55fc953782e8 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -556,6 +556,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > U32_MAX - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0


