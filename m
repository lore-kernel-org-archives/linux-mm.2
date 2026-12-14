Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 92F36606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 03:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NBKgPtj+
Received: by kanga.kvack.org (Postfix)
	id 219076B05E4; Sun, 13 Dec 2026 22:05:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1C95F6B05E6; Sun, 13 Dec 2026 22:05:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 091CF6B05E7; Sun, 13 Dec 2026 22:05:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D252A6B05E4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 22:04:59 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 6A95C140211
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:59 +0000 (UTC)
X-FDA: 85541096718.06.42FB6A7
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by imf05.hostedemail.com (Postfix) with ESMTP id B9526100009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NBKgPtj+;
	spf=pass (imf05.hostedemail.com: domain of 32FwfawsKCG8fbheNicNaQNTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--souravpanda.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=32FwfawsKCG8fbheNicNaQNTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797217497;
	b=M8ZV2taPxMyijQ4GzjQYf365roG0/JJKdXnnAOIXITTVr6AtwawFaSn/i1KYL0M59zGyRJ
	zWcx3OBwNvK4QEp5WAQXP2gDM96DHLH4eijrCZxpsBTl3gcyNWO7w6qGizOiVP7vK4+xJ2
	v91VYWM4h5lnhkR/lQ7aVqFZiznlZJI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797217497;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
	b=cwlPtgugG2hpD1NZa9wu0htyiVrsjN5YFoyEwp8QKRYJcAVfEA87yZ9wZwpLUdTUKpcl0W
	8DfwLXwaIJcl4G6jA3kT8TiOco6h23I7vasMxz4VuSAqqA6ElmU4LDsh/QtEWUNrfF2DAV
	KV1EESnvMpImUo5OzBGvB2GTKtKsWRM=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=NBKgPtj+;
	spf=pass (imf05.hostedemail.com: domain of 32FwfawsKCG8fbheNicNaQNTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--souravpanda.bounces.google.com designates 209.85.167.199 as permitted sender) smtp.mailfrom=32FwfawsKCG8fbheNicNaQNTbbTYR.PbZYVahk-ZZXiNPX.beT@flex--souravpanda.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57f0cbbac11so3031341b6e.0
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217497; x=1797822297; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=NBKgPtj+7NaUfCKM8+Uj7DM4Nla5T2mUY3516P5jegcfrLUzdj3A/1dPaEYgTWXt/d
         0IEdW9BvkLmMDoE9d37Z4UtYioB+TC/N5chBDPV6ZcXln2520ANbWrWxYF+UsWnVUVzh
         fzw04viFOLuyP8e8ObkMLwKyvJNe2ThCWvIXpMCsPv0v6Xr815eQmUtGVELKsIWJfzMB
         S1EHv8Fg2UMhA4/Yvsj9rhRD4wuQCBod8OqEOiQW4IpMB50gaOimWhIa7u5XJMi5VaVh
         al2NGpIEWFChhKAJAdRPSUVuDcIgP9JLuorDN1g5i7uq3XhhxrETKv/5GSwVszUbsKMB
         XVwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217497; x=1797822297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=xd9IscYd9euX5GlCVCfJFNVDARQel8TqncpGoOQYugHV8uV6LWRs8NcpORNQzwFdj2
         q0R2CTWvaNhawfdHSlHQErylhC6silL3alLAoq3g9jejKEYfEDZDh2nhnlb1rXmq0E19
         rToJ0uHSt6+S0fNNBJ1IBTYjMtf5ucjY2qClNOshtiPES5FNDzY0tuTf47KPSD0kLBb0
         JHjWysZ3NoNIls5uhwhuDAQu2ccfjNPG3MbCEVrl2TpcMQw5QUcXQKzbStPCQbMOIJl7
         UA/PEl9zrkBPU1FgNCDADJnup8dBN3Mr4UKH5/9tqgezhBdhF0Kf7zqG5Kbf2c1FVllk
         E2Aw==
X-Forwarded-Encrypted: i=1; AL+hErHpzdk9mpuEUaZUhAC12Zb9fS5se+QCv++/NmbflTfw69Kj+7j3Gc2jV/9cMYRDP0prqQlJ58jV0g==@kvack.org
X-Gm-Message-State: APuU4Z8Jlqn4tVP9qAiiebXvzknyxMH1+MeYkfC3GlxVDwEC+AHGKcd/
	zubpOlQyZTfkhlDkmK5ncVKej/j/RQ3jJet2WSlGy1hXETBVfkRvPhEOYz0rh3kAb4C7yPY7EAT
	zOcsqEpFo4t9w2WaML1VF4RllkA==
X-Received: from iohf2-n1.prod.google.com ([2002:a05:6602:a5c2:10b0:9ea:d3e5:958d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dcd:b0:71a:eb80:7546 with SMTP id 006d021491bc7-71c5b4a38c7mr5284173eaf.35.1797217496566;
 Sun, 13 Dec 2026 19:04:56 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:46 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-6-souravpanda@google.com>
Subject: [PATCH 5/7] vfs: allow fallocate() on character devices
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: sr4czbcixqqiicyah8htpnyd8jpdg9ss
X-Rspam-User:
X-Rspamd-Queue-Id: B9526100009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797217497-452702
X-HE-Meta: U2FsdGVkX1+K8aJLw6FvLsdGVWFQBSk6uBRC/Dzv3QGHef2QRkjlDD8sOr/tZjv9oVdsvRMrTXjSkm9GZ7JVqItiB8aSetla3noY5nLpDggoYjpJ+Z62CU9MCTVkeFX5sL8FDOkKK0OGaA6z5ZHbAEy58K4WkF4E4CsYUw1VMrjH0lBuj/w3AGHWJnX4M2X8Av651oE4ZTW0E9uYJeGz3Fn2NRKxdCq/JkqAO53GkbE/mMTftYg5V7/TrrVgEp8fd6PNlPFcx9Hdcs6y8FqaWJk966aGTruYFTmRLSJm0QGPgbN5OK5LQAkwx9BPB4cL0C70e9Zvvkd4kKfZrrczcFWSf5HLlhQlvU5FhaFp/sRIpkI9YUvAcmoZsH+WO1yVDTI8X+MZv16CTZS0Bq6Er4l1fTnNbNeKIB4Jghonei5cWYJPZ/7DflD8qmAhP6XWEflxf1pfjlQmJv43RdDmQfvddvWrByFKSIO222zg5zjdiai7iX5P910KS06fgne+ffmAHjITA5Vn5b2UITlgDr+Az+1lwewaQZPDZhgj2kz9zvWPYzWB3ZIFEhRdtVjuZ2pUyv+t+7GYYKwVe0qj2f3djLcgRXTwPn0Gg/IKq62OydRLsJ9myaVC1oDNfpJBDqTk95m1VVi7lk92l6iGM0XChD9Bmjxh5MwSca+TYgWUzlpNN7bPLa5B/jCJvjaV9E8yMKLU1CZm99IsnmNEzwvSpCK1phYCVDM80DOS97wjkK8HnN2FmQhcV4O4+6Kr47T19XMjG94SADTkdhyOAj03zUK0Bx7f56orWTZ6bo6dbUFoKuxUK2mIQpSWmY/3Q+Xa7u8hTOR5GHX68qjODbGdi4XAbvDZAkhkSOknk91y9yI21c975428hLPg2MUj847a84wfYJ17q3oIsR0SfpuoQwBF6/K+gUp2fcESfv7TO0OvfGTrxrLWi9uP9qxt8fqIbuEXdst2qa8e6rt
 v/DR6MG+
 6NbZGsWZ72hCfycimksHKm8M7slVVVVfa4WaMuLnWvSJ0QfaZIRrO9FVAm0dAkSIu+vgNfLKmFTu627hUAUuh2aHxOIO21FzeofSDafiOqJcg5GVs3eDfTV1faQr6IBD/I1gyndt65OvTSGWV0empdRTb2LIAXA23d/NQqhwOTCW11h5qX3xrtgWuIf9j2KoXjdXtslYqVnhj7JoXnOsTAR80Gx+R8aBFazFjHVHby2z4N/IrYbogtNSAkHfEbqrg8aVwrwyKSOtARS9ctnAYLsNFm6TjET7JAnTSLMULRn69LHTmOaFBDL51a9g5E1k4g0zfRIovSgQb0K26MP5n6wDgEGs2KjK63ZdLRF6ub8JHUK+76Gau9BsyA3cl5aW+Z7LkGPVjLSnxfk+mh7zOXny1WJ6WaB6grGCVTB8Rqxk/h0liHXLbSjP1c4csy8cR9iCMXVbeXEyYVhphJ3GfpZWodvZrvE/cZ16xqqHI4MPhOtJtEK25WHnp+XBLWRgHXN15IiLwe+V+0Mn2tppK7eHdfl5W1RvOvk99t4SzeHrrg9ZcvvTklIQjN0d//ZL/rHrmxuwGioGJp0FLZIXWCGRAnrg2ds1JAy16kVOIW1NGiQM3J9lYX95mH9R+iNik/+cIkSRsZr+T7P3rASKsqpqrjuVN58i01CWm8DUHvv4bkiYJ7x08+jk12I7Icet8/Ax09UCKokqHboYNn0p3qlkR5k2k9p7+/UM+2CyNfDhC91PeFO4zdYU6zSbYk/wLDG1SySPwEumLOAc9ZUvtQAaHfLc22lcqVucyF2pt/ZKu9ESgot06ANCkbbAZueysNKkGLvuxIiIMqkwJMAUaDqqk+nku6oKtXyqrtqOwjUywsECwgedoKMxyo42HrsC1bkhl
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let character
devices through as well, so that a driver can implement ->fallocate().

No character device in the tree implements ->fallocate() today.  For
those the only change is the error.  Instead of -ENODEV they now get
what the checks further down return, which for an otherwise valid
request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
file on a filesystem without ->fallocate().

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..95ae2d2c1f075 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !S_ISCHR(inode->i_mode))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


