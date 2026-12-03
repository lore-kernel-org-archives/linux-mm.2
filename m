Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C13B6606A336
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 14:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=NgnkcINR
Received: by kanga.kvack.org (Postfix)
	id C21306B05C3; Thu,  3 Dec 2026 09:24:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF9C56B05C4; Thu,  3 Dec 2026 09:24:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B10666B05C5; Thu,  3 Dec 2026 09:24:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8F75A6B05C3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:24:13 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 65F381606CE
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:12 +0000 (UTC)
X-FDA: 85502891544.24.4CC7B67
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf15.hostedemail.com (Postfix) with ESMTP id 15572A0017
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:24:07 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=NgnkcINR;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=wsw9603@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796307850;
	b=O4Gw3ZgwAtU2TMvy/jkaq5844r0vO25j8dIyotIi4N9CwFhSMbaQiiLZIB6/dOGSBLt+fD
	QeibIce1DjliwcZsPLOff1vFthwN9A+b2qKJVFF2Da6VLmaRE81notXhrX7ZdL/P4+RQb2
	PpNz3GnX2pcjthj9c5Dc6NsGMT3hm58=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796307850;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=jhonJY6BrHl89U910qKVxl6kQbemnhj857QdCKUlvqs=;
	b=Ne5DWK7Lx/RBVEXUgad/gyb7dluoRhglHN9HZoMYV+QA12c0Ue+OwH730GSuRhFl/+gLHB
	h2HrLc2ANkQqY7T14VmUSxo97B6cmuQWhew4SiayAjl4XcufKt3icRjoGyKahZY6u8tNwX
	m3YlTPPNXI692FjZ3Dqb1k07Evbe7Hs=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=NgnkcINR;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf15.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=wsw9603@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jh
	onJY6BrHl89U910qKVxl6kQbemnhj857QdCKUlvqs=; b=NgnkcINRsLh6r6TTG6
	oh+b/Xi0yRNFxiQN5TFoZIXAvu02W3LJ1aGZ9QyaMlsJHLeNiCzAtMDqpGa5Q8jk
	cenfLOIXbonVhieVLkUo+wltQ2Qup7Ab8eSloLZ71JtYUD0Q/fG0o+9t5w2IlSt+
	c9bvVWUlnxUNssicUr0MxgISQ=
Received: from wang-MACHR-WX9.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wB3Ps5mexFrJSl9Lw--.28678S2;
	Thu, 03 Dec 2026 22:23:35 +0800 (CST)
From: Wang Wensheng <wsw9603@163.com>
To: vbabka@kernel.org,
	hannes@cmpxchg.org,
	surenb@google.com,
	mhocko@suse.com,
	brendan.jackman@linux.dev,
	ziy@nvidia.com,
	akpm@linux-foundation.org,
	chrisl@kernel.org,
	kasong@tencent.com,
	shikemeng@huaweicloud.com,
	nphamcs@gmail.com,
	baoquan.he@linux.dev,
	baohua@kernel.org,
	youngjun.park@lge.com,
	david@kernel.org,
	linux-mm@kvack.org
Cc: wsw9603@163.com
Subject: [PATCH 0/2] Fix spurious warnings about memory allocation
Date: Thu,  3 Dec 2026 22:23:04 +0800
Message-ID: <20261203142306.468748-1-wsw9603@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wB3Ps5mexFrJSl9Lw--.28678S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjTRnjjdUUUUU
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC3ggYIGsRe2hwIwAA3U
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 15572A0017
X-Rspam-User:
X-Stat-Signature: w4wwj6k1ojj53sj1cjexzopm9ftz63no
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796307847-399682
X-HE-Meta: U2FsdGVkX19I8hQZstMTSQigPx915VGAIKHsE4mMvguHV7m+vQxsQ6XscCiVX1B85kZpyNcDtg9UA6+mjgzrSpF5k8ANW2Q+KMN31oErLoF/+D3mVZkF0UwXSCygD+SkOvPi2csPDnAM0ZgZXDSf9JP+PZDBFAjO/J/Ret7hYO6zZBSwnaHjxX9VLuWpGg/Taj3V29V0Qc3ADD9yh6R5dEQ6jONoNUTARlhjAFmDU3GNzJ694K/JLZ20d2ZcHUNrZAyLdiFmMclhCqUEybLajMCD0NYk4me4bpvDtYSsKGcymwyWffI2OpZUCYbC0qDyf4ctPMKM4tzaZDNW/4uQDof5hVMKfqAttT4jB6kK69kccRjlnZ8uUNIgxAzg0KWJ3rDunCe0FpYNIUOZFKEtCRnYKEBzzOUl5sztgEyaXXyBVNnELWILW8oysivGXlddc/sCQPebTELOOYEk/DFIMFkcZo/2iVLRswVwmoKyixjXO9ssU8MWBUQpG0i2H2lfQOK/eIckf6P6Mx/XDlBzW/qQ682j8/upz+ifEAg8hnj3l0gmEvSIkFF+qN/NGQvKr1KRESu7qzrlpEHbQc1cnpeKJGpszh5jsfEQUKYx7+UDj7kMJChbWhQ7t57ebvpNu4mz0K6cx+x9yA7Q94Xr9d25aX4B03mSqilbUrlakwW+qE8dU+8l0ljr6eLkPSPe+emQsDJudWk4j3E9hGan5fJGQY6zzKojDYVLnvxcNBwqFq1w8yJhRy57kf3fzKcpRvWSJIkLITwGTGHaLDleJPj86P+6WFxCxNl9o74fM/F/LsY/yxrwZ+nnI5RCMOfOd5+In+bN+syMDg4WQuegZVrzouMeF22d4hleXE1j/gyVoaLkOYlTx5SkqQV7K1GG4U0dEf4ps0Ns1kPCnIY+oTawP7v0ESt1bSWq2en6afN2M1JPt/KHDxNa9vT7z4pVnoBWLEZBUY6KZUW2m8J
 CVYqIMhS
 p+7PYBDPMf1Ix9tA2IlNp4f5Y+LtdczcrjafGIdKngNCLGDnC2JuFrq8Uv+28MOBJrUOd4Rcz1VlJkfn/n/xwI6RUcFjG82/9WgbXWINtsg/19NxXiuRZX4NYqvlIKlRMfhlQ7rtS4KZyvEM5875lXakAQ9H5v4ljKFKa1o+pu4jSStLlBLLc9jgw/AsemDyUPpHy7zFd+C5yWLu3UEfLhk9a5r0ZMnXZAvDNTnJqbxHVuaV/kkdJRdyfWObXaPMXzxxESw9ZJCfve+DujrsKgml+RSjcmhqWEuF9xr5/qJtpQS7sjQ6z/YlgZ1NAUKbIO5GETQiTW3dxFAZWxVdBV1+mHAoW0yTzxwmRqoy54a2ZXczMwG7ip3JedUNVL0Ef9EKdHxb0g74uRVgX9A4/VXn+2Ks/nP5LSE1C9BSOHkk0KmBJcUUkYR6MXZNJ/Ln9NJRLM8RfjCFmwDSblAyf8OGTk3lcSKrA/dl12SS97dYkKOw2tNj7ZWkkvGGLJOix8auQQA9D+Uy3Ot6IL9JxMh/11w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After upgrading our product to kernel 6.18, we observed several memory
allocation warnings. They do not affect real workloads and are false
positives, so address them.

Wang Wensheng (2):
  mm/swap: Don't warn if swap_cluster_alloc_table() failed
  mm/page_alloc: Move PF_MEMALLOC warning to nopage tag in the slowpath

 mm/page_alloc.c | 25 ++++++++++++-------------
 mm/swapfile.c   |  2 +-
 2 files changed, 13 insertions(+), 14 deletions(-)

-- 
2.43.0


