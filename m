Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CE44606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:56:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=Y9q4fpex
Received: by kanga.kvack.org (Postfix)
	id 9B68A6B05B2; Wed,  9 Dec 2026 02:56:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 966236B05B3; Wed,  9 Dec 2026 02:56:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8553B6B05B4; Wed,  9 Dec 2026 02:56:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6122E6B05B2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:56:53 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id DADA4140332
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:56:52 +0000 (UTC)
X-FDA: 85523688264.16.BCD4FFA
Received: from smtpbgbr2.qq.com (smtpbgbr2.qq.com [54.207.22.56])
	by imf05.hostedemail.com (Postfix) with ESMTP id E66A4100004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:56:48 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=Y9q4fpex;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf05.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.207.22.56 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796803011;
	b=YeR3rnvIPDoTO9qHY1no5XwGqnFtyvqXWkmB1NlFBrzZjgYfcLA5kUUuAvINUCiqkBj7NC
	pCfXlKU4ZsujNw05lfgvChY99N2A5zGyRr9GfT+VXspMcn+TWesA5/2Ub0Cbg1O6h9IDQb
	W8eeq3/aaynXcYLbhhUmTdZIMYYfSes=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796803011;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Wt2itYmhWg+roj3i+fuTLnCGkV9I26qz3lvp8wuwpos=;
	b=6tzinittXHaphnwUfFKoakt34ChXbIZiZlIvv9iPayDsk8IsNHmYDMdC/MC55NCsrPnHkk
	x3lJYVM5V6qqr7UhKqJPU/bC5f0jSoOf06qc+y78CkVDaZVa7BxdgsN/6etJqRNhFOPwza
	vchiAnC+np2rxUWCiV/MQER2R1cQva0=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=uniontech.com header.s=onoh2408 header.b=Y9q4fpex;
	dmarc=pass (policy=none) header.from=uniontech.com;
	spf=pass (imf05.hostedemail.com: domain of zhaozhengzhuo@uniontech.com designates 54.207.22.56 as permitted sender) smtp.mailfrom=zhaozhengzhuo@uniontech.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796802994;
	bh=Wt2itYmhWg+roj3i+fuTLnCGkV9I26qz3lvp8wuwpos=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Y9q4fpexNL24WktJ6SYBl3MH0DVkzYd35ZLJ3X5dN83ARGFv0EDWHOM7Kaaz6RRos
	 0HX2iMU1ee95O+N4Z0D8pK0Z7UFBABFMZICUWFdizz+XhNw2O58WLza/ITPGJkEoPF
	 vPd4xbVYQcEREWNTPid2mcL4tVhhTXwf0Y2A84uc=
X-QQ-mid: esmtpgz10t1796802978t3cb5319c
X-QQ-Originating-IP: 9DG2lkvEMCcV9iMV4K+ZfQKWyXu+zZ3NoyaHshqsLyY=
Received: from PECI3347 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 09 Dec 2026 15:55:12 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 12626041704753252107
EX-QQ-RecipientCnt: 7
From: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
To: David Hildenbrand <david@kernel.org>,
	Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
Subject: [PATCH] Docs/admin-guide/mm: fix shmem THP policy count
Date: Wed,  9 Dec 2026 15:53:45 +0800
Message-ID: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NXS2va6tlRxUGy5JjJ9S8rQuEszsx104CbfoOGHoS3XlmAlhl3inbyx/
	buySbgqyO1ozX+1a0Hmf2fXAbxNe+HNBUuzIfpZ1OIh1BV7iSZfvYLEnYrQCeqFp1boX5Ye
	0XzNSYKYU2vJaKXHKleziwooAf0lUsiARbP7wbjeUrjDmE0VL4zMX+tHc19Ia4HUR7guFV0
	O/9Zxj5anXMT5yEwh4S6wb8p2b1Xg3VZkhv5M1wc1+u3DEijRUpunYqLQvMnawMv1g9pLpr
	GFsVR5PHChCeRFT+QXuDtuFgcpJpsla9x89xz7olS34CEiU27LRdUfAi+WkzDOY9/HdbEE2
	LSCevYla2ursjEqjuubWKmztQx8Gw5VrxGNXkbJ6W6lBtJIeLvevJfUFW+IUDg+oO3CmIje
	r5ZoMyprZJv8WvpGm0UO7GdFeiUa07PrmAzieBfRdtFJnBX35WUralIgyXBjs8rUrsv7cLq
	Kr9iZAKdovofujGPQgupinP6YrncWxyu88p3eYyZqgDTF5gYSQ1RG5uF9/cbonK2ZwsTv55
	7bMyKDazAIz/gOerHDDfQAbCXtwfuP4Ep4Vw08bpDxyqkhjdzow3xqYvdSOBd8XX2xMy0e4
	oyWTa4L4jnF0H8AO3WeEmUQylSzx78fwKBMLGELOV/M4C5Ye3BKMisswwrJWPGqoG/9uyPD
	tqH//qqkQbZ5sjRw2Hv7Pwl3SeTtGq+wKc6YOKF0eyHdvSQBrlo7ROKfrqfzQwp1/09hMgz
	7mR4xvQFbU6wjVMmas1UdK+TAQ0KO6+y2IOr/NvLmZJvluuoKVKV97HO356Pi5HxUq5iqeJ
	sH2fCacuUr/VrRO9oVSEhhEfU/Dzk3NduqCeCiLBpSuLlQkHgwrgiskH/2GnzDrvB/TaiAg
	M3uTz9g6yGst9n6H6yObfgngoCxrh93u//vVuN/7YLVh25JzXy4kiAYaMDCmUGzP7Qq5gnu
	c1c0cXRvpk5oidDLo/zKBjPI0ikm22n9JJCu9z5KGfOtcmnkQtc1RUtvAhGXOvb+YLY947u
	QNWrp4k4derEG139KFtkHuaLms9Qv54Rke+4RR9frRU1EPlRQr5ka2B6Vm258=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0
X-Stat-Signature: 4s8kr8uq8ds9ggrd8oph4tnsujb15r33
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: E66A4100004
X-Rspamd-Server: rspam07
X-HE-Tag: 1796803008-52024
X-HE-Meta: U2FsdGVkX19ygqLjDkzG9a7PMQgXbye2GXleZok9UCWq+zPCzEim5omJeMP1e8Le2MyxfwDyhcIKcJAf2EhJMtxvvND0CQgU0niH711Cc7nH8xE1vWMSd0fx7pbSllkU1EUm/6M/NbNgXmRecm3XY8DzRwm64z3bWabe+G5GzPuKQyS5ZaNlCBvSfHblmD6XtUgeBKG7wSm5dfYa4OHFgM68rq/klbfvAu/td7Oj6tJcStaz2Py02q/rW7EB5U1wW89WfddvNez1sub7m2uIJWV0gbUvNg2fCF1ocF1CI8j0cZHSTBUMwcUopVWzYmUrRGY4TxqxHZNASf5AqDKJlLendL8u59kXWb33iMASJFYTsS8EdRJkXqi972kSgw1Ui/WfQRz1RNtyTJenyZVW5PYSP/q0y9z1l2RoXL9If5/9KN3L2HaiJbb2apqYLQfjv/1vl7y0UVnjhdCEC4QrTzS38WdXrloDLKng9JKOuXiW2Gdka0QttqiIO+bFkBgIbfv9g+1uedP4xKazbe60XrWRzzjQnRr/cVz449wLhh2+GvrtoI2wLFChvf7rqKn+isM0e3FUaLLdHI9yLN7FvlB08G55rfCS5vGCbY9gRuwKPiAc/+DQxZkFsyNPIjjhv/4int3Yv/sU/IY8IkcdMwe6j42U61bGqIWHn4is6k9+pgyaeNGwedo3fWGFPnKTuJuoIGff6NjiBQ0xBig7Eq5KpVIwg72bsxQZVmBVh5Wb5GF9RWcFJNmLOcVrW2WYL/ubJA3XpgyZCcQFldmnDjs4lVEze7gzMviYp6dFkfWZebHKs+tJBQoWS09yh3CDup3npfPs1t5ThFaIyVHHCVxUPw8YR+woVrR7mH8U06Po7CgYDmwRjmC8QV17dLYpVRlHFnSvkNM/OPuiP/vameuvBfhe0biGLmWOZMNHtsxVPsoWEz3nq96AJCvvg7lZI5N25+aD+c2APypNGrL
 pIH+nebw
 CchrGjghh03rtGUzT2LlXgIeFfb3uwkSpB0at3GC7faNQ3251yja9NzLtqTltiY6DJ7K7EUT5IuMOLsbyG4DPSwuVEudLZBbfUNCyknFbye3V6E86Y+PbJbF7lr0fz6LSnFfiKR48KATQekaT+as/iAglqJk00TgmbtzIe9MsDs2g/DtzOpylxcyklo4hUx608Hve7Tghcp0kulz0H3LiBemnYg4/Ar8vBMkct6vcXoL8SmNGcSRkzeLozHrrJN97eHahGvRozjRHud+WSJIUqmfFKcYhUlleaQwBUZGxVBHrW0+2ryljtSQpA7nRo1wSXzgDUOPcC7VRSLylKVQO1+1ADTS9+fLmQKoAkg0lgcCf/HxCK7rIs0qaza2R9E7AlvQugCKKX5z1Vf8ESXwK/1ZhdEbI5w3spZOQWtAsfxALoyh79PZZKs2UIB6ZGDaANJxIthf+Av9B8zrsPW0NmuwkOcz2LqKk3Bwzg43CUgfY6u7VBaiwxHzB0y4Ay8sg50JneRFZ90AyvAZ322j5Uc2tOSxL3zB/q7Eu5QbXGsjdg3UXQQTnJXrx8yd38uDLL/Xy
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The paragraph says there are seven valid policies for
transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
accepts exactly those six (always, within_size, advise, never, deny,
force).  Fix the count.

Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
---
 Documentation/admin-guide/mm/transhuge.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
index b187d618452f..fd427d44f822 100644
--- a/Documentation/admin-guide/mm/transhuge.rst
+++ b/Documentation/admin-guide/mm/transhuge.rst
@@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
 Similarly to ``transparent_hugepage``, you can control the hugepage
 allocation policy for the internal shmem mount by using the kernel parameter
 ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
-seven valid policies for shmem (``always``, ``within_size``, ``advise``,
+six valid policies for shmem (``always``, ``within_size``, ``advise``,
 ``never``, ``deny``, and ``force``).
 
 Similarly to ``transparent_hugepage_shmem``, you can control the default
-- 
2.50.1


