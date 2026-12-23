Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58481606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 22:52:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=01l6tgGe
Received: by kanga.kvack.org (Postfix)
	id 1E9E16B05BC; Wed, 23 Dec 2026 17:51:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C2A26B05BD; Wed, 23 Dec 2026 17:51:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0618F6B05BE; Wed, 23 Dec 2026 17:51:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id CBB8B6B05BC
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 17:51:51 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4856D14098A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:51 +0000 (UTC)
X-FDA: 85576746822.27.1741C03
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	by imf19.hostedemail.com (Postfix) with ESMTP id 633E71A001A
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 22:51:49 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=01l6tgGe;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798066309;
	b=LGPbmKf5rQIt7jjWaotf+yyGvB64QmDGlhOwPyL0ogTv90WJoTGmN8Z0CKAwTeCmAJ+DbK
	fAhPhqT3sjdVSIzmr5jeexGS+WWIN9cATuKIokm+TitjrQJTUQBou/AnasxjRLlIFr+qVG
	RgiMFgwHkUcST2ITs8Ka/jFzwPVJCPI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798066309;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
	b=aAqaXoGL86PXCP/l9E7NXrBRHYEqn7L07vZS+Tx7l/TKFoZ1iB1NaaJ+PXniO/GeNCpcG2
	dIkZ84SK6vzFxFMeqi+1MROEZlynviuTE/RbfS5ci1/6f+N+vEQ9oxFDBZDuI3l9GbbUvB
	9UtULvuV9T74l+yjswZ4u66C58k58zE=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=01l6tgGe;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of ndokutovich@gmail.com designates 209.85.222.171 as permitted sender) smtp.mailfrom=ndokutovich@gmail.com
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94c649bfee7so167631285a.0
        for <linux-mm@kvack.org>; Wed, 23 Dec 2026 14:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066308; x=1798671108; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=01l6tgGenaUcYRpO95MFN6tBPQxc6SV6UzKCCwYSSNUaFosWG1SmMpGpxy+JP2XJdy
         FbMR5v3CXwKufo0/4u3gqa6Wd1nNzjz+UKPNW7GkZSagpaSlR2+G4JxUZ9piAjE6n0U9
         zoURT+QuaIxWlWz3s3ngU9gUBVkbap7DXuZShyr4wlCZnf0NTAznaGy2qzF4DQZ03q6Y
         DHKKHV2LJcEhutWr3EnDRbfA65XVYUo0hSu82GPm1cvdOonDVKaf2AzSG5ez+OUwAirB
         q0PamKnKX0V1OuN6lDrpWsypz9dlf1rYvpbKlN8oG/XUbEzq6J7ufOvSe6MYVr9HvkgG
         lrLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066308; x=1798671108;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I9pZg70BkzhdPuy2uWJBJXVt3JcNcUCKSofL1u/vj00=;
        b=azQms8qu3Znd3xhtbzDeWifFrnLAg63M8+mr+sceTO4Z3Ep5kDzDZNf0sV1VIcs+sq
         t2oUSjcleywHbUa5RIOFgMD2HPWHX3ZlsTPr8SJiYpQbAOVPgSbUIDkyvmx307CMxvrU
         1bHqBfnT0Bwr6lVZSyiV6FPIyKAimkNxsdD6czXMP9Cc3Mpw9oCWVg4KNWeYWXlBHFL5
         NHjS3YDvkAeGd+LcplwS/fZDOnyKwZ6SXxE9k7fYVpIj2D1jGWdtGYox8/FEaWE36PW2
         kq5ADIrOM6zBFSRJZhc/V5oyV7bLqTzrLlIjJ17anmF5fRub4Oio9cr8hcKdgMWwuWgu
         n76Q==
X-Forwarded-Encrypted: i=1; AL+hErGmSe0dRyRMTC9xvvISJTHUxsdNWhuLMMp+kzTuHSQj5jjjtqMfDDgxXAcBWoyI16mQPm6XGSW0+w==@kvack.org
X-Gm-Message-State: AB4q+uElzSrqjJ8+LVgp7sgBpSfLRRj1f3Dbbg60KbpPGEwYE+evQawn
	s4W8k1PcU8Q7ztfCK435yH+kM3UScKtXzygKWkTjRZCWTxft0HwP0yTM
X-Gm-Gg: AZFdTZfHClr42Uu7rSz0ikMxaAIj8X94x/F0MDj6XMVdGYiGm6bKdxpZ3pOytjkz84F
	hDmlnCiZ5n0PAgOMii4GECKV3bFvg0wFn85h6RqpSIYYpPmZNBK44XK1yAu/yPskKl6P9a2B09j
	liWWgXaMXOkpHhIy/FR8+5XsfhqGRQAcQoE7lHR1OIf7E2raC+dayAfVhsen82u1IWHf7qpq8vI
	/odXoh1D6LrGM4/pb8BhSXI7OeE50OKLE1vWjLrtahUkWbPlMzmdeM+xtdomt2ueSm82Tq7uoq4
	SC/opJmgmQ+KyJk4cfUx9KfW9A/8XJsPbEOEYZoO/S9ahEijEK+eyUY28v+EkYuyhuKHXMj4Wwg
	dfUOllzYrInFGlQELX82aFrtaTCYajniDFgSg0bACCv/5By8HSBgnOU5cF2l7hLlpy0gPEEkg86
	X91jy5dX5RNKskTggrNDQqG1ErGTYGcKBWSBWSUVutw1OxzOMeN1ir1L8cnk0Z2U2I8xLwSOSXW
	Rs13JythlAWcO/pz3b59qVXUQ1CECwR3KyWQgcOMbs4Z53hwc0SNdNLtzkD4R+fi0ZS/2Gqa8Xy
	TO7Tx7w6VAReaNZgbuGjPR67onoJs3TEyNgfYW85V0GLTyK2NFUdiUhjaIEfovGt/0FwdnXNwRy
	9h66eX66LE0I23IpqHW0nEIcokQ==
X-Received: by 2002:a05:620a:489a:b0:953:6409:3e0d with SMTP id af79cd13be357-9562d93af6bmr1297981185a.36.1798066308513;
        Wed, 23 Dec 2026 14:51:48 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm1108551885a.21.2026.12.23.14.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:47 -0800 (PST)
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
Subject: [PATCH v2 09/10] minix: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:20 +0300
Message-ID: <20261223225121.304-10-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 4885rq85a8c8d7zjf9w4byz3wwspino5
X-Rspamd-Queue-Id: 633E71A001A
X-HE-Tag: 1798066309-72033
X-HE-Meta: U2FsdGVkX18AKNXs0mDckMrrmTW0rLBQVA8xyOefcnnL6SiKrTQ0tHR/oDjwOOo7WZmXLLUvG9AOAwBE/m8vEl6EcfqAemKtyWVRH70EWk3NtCGLstZvU5JT2/rvGVBJOVmyUm2o4QS8J6aAj5W+q+iNqpz4UPiJYOzVq51jAd98jbp1TGB4aAvdtXICX+BfHpy+77CwwJpvEeiB5LWwDsr2G732OVmO0xsY+GasQXxK/zH2aTLkGHxG/el4CD5WdTtWlwmpcqBoj3fSSKaHX19z4SNNPSg+KavEPAP8IASPeb45rbGKm1WNL12lF1TP1ikz/cCZ19ugTatniJNLyNZxM5hZC2YGhn7uykn+2RLAtmqNSzFoyb3TQcLIXmQxrbUk/1K1zZdmiIE40jPsncev5WI1qbnkKQJsDjPXex+vyCpmv7rXnCihTMMS6ZYxufhe6dtubhLW/tcV0joC7MJrhCPD9iyjTt7heL0d2AB9YHcnPy4yXbMM4MKAoTUxyiq7Nkrc50oPLyzcZ/IRYqlAd9IexOxAU4oNE7mVoUp5YQaM3RUDT4Q6ZvcAg0i/BPWViu9sed6L7v5flgHDh1hUmzWrOxeqtE5fxaZQ1NsJQwax47eO1doxOm3xo53/dVxsmW7en+MMb8+IDKKIBAkQZFeIp6E4s1e826GiTRjYl9i+xEEoBtAQ9cW3xahNesUgleGUdqOaWDezAEfZh9Jxl5PwnQLe/Pjn74J4gZGi/LNdz0i1Vv6zldEmLESUPtZKWWXXn/3GURcorOZVQNLA1rPv46T7ItfMG22WdPaar3HksZgANgLcqZrtf+c9xofEeN5zGgbzFHACFlP1mf4qBl0k9WGN1n73oANPe6JCKLGuhPN3tgQ6JGyCuCHw6+HRRsOWTUTsJz2sPYHKGDhUVG4u4eJWQUCh3Q432tBBRX9rZkV/KeP0QFt+q/X9Vd+KuLuQ074l2Z4ezIn
 nSAodMVz
 PIao3XMN2TDuZvp67MHKBFdPszQ0oKgWRgnExSwMPWD+z9adF4flsO2IXIDq3TjUf1H+FcLydbqTQqn4Hn6toxLskvXmeowBh/q3A+ttbZgkRwIRQ4ON1T3dp1ALbJhsihaujw2uOFOHZtsTqC375U5vE2ANZ5S1UnN1F1bR67Qw+aNf+PgqnNc5zPumaXFCxL1DLkNpYZlrjQvU/Gd+htaQEux7KXxcJgZGGbIcfmf/6l7+lpmD1GonGEzvFPfVioaQ6zmTbnNvj2+lgYr0K/ZUPTxKs6oxxXB+ad/CVe6Cwkw/lk/YM69U0YnSzdgcMTyvzyBfb0gv6obOpuITqhRi8dCGb9fMZGvTHkysYjYQRZyft4X0oegpXu/7EzQFRETnOsuRXaa7Fv3Yh9xa2mQMTvzvtcmq9yd93vPoYcyp06W1dyYjbLUigbFxFnQPGSt1ZhePVsEbwZAswWTbP/M14IDWfO8YqWt+fCRpjJECgm3iTuFub/kwNaR2zBPuFp+a9NRXIb9TNo6wFY1xsmQwoMtScs3YkKFTRMQLlxmz7i1AI1+Ska5hVKKUXs1sM81X0qVKHyTtlov2Q0PUsYgMluHnlPGavLtVrW9x3vO3lWPWAkqUBhs+Ux/mzME4cAnA2GBLh4r/s6kwTt0See5pDmHd7UtKnXf4/wqZofmKngyRu9dA16x7Y6iaqv5kS+IypoPuPux4l516bFI1NasBcjsenFGf1kDVDANJDkFF2bWAwSOPRXKBrmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Minix V1/V2/V3 inodes store i_size in a 32-bit field.  With the fixed
dir_pages(), minix_add_link() can grow a directory to 4 GiB on 32-bit
kernels (and already can on 64-bit kernels); the on-disk size then
truncates to zero, making the directory appear empty after eviction or
remount.  Refuse to append a chunk when it would make the directory size
exceed U32_MAX and return -ENOSPC, and check the actual end of the write
at got_it before modifying the folio.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/minix/dir.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/minix/dir.c b/fs/minix/dir.c
index ba0dd17ea8e7..0e5d97081ec8 100644
--- a/fs/minix/dir.c
+++ b/fs/minix/dir.c
@@ -251,6 +251,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 				inumber = de->inode;
 			}
 			if (p == dir_end) {
+				if (dir->i_size > U32_MAX - sbi->s_dirsize) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				if (sbi->s_version == MINIX_V3)
 					de3->inode = 0;
@@ -272,6 +276,10 @@ int minix_add_link(struct dentry *dentry, struct inode *inode)
 
 got_it:
 	pos = folio_pos(folio) + offset_in_folio(folio, p);
+	if (pos > U32_MAX - sbi->s_dirsize) {
+		err = -ENOSPC;
+		goto out_unlock;
+	}
 	err = minix_prepare_chunk(folio, pos, sbi->s_dirsize);
 	if (err)
 		goto out_unlock;
-- 
2.43.0


