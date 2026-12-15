Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B7618606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:09 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 88EB16B05B1; Tue, 15 Dec 2026 08:42:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 815376B05B2; Tue, 15 Dec 2026 08:42:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 708746B05B3; Tue, 15 Dec 2026 08:42:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 52DD26B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:08 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 520B21606E5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:42:06 +0000 (UTC)
X-FDA: 85546331052.07.43B99AD
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	by imf13.hostedemail.com (Postfix) with ESMTP id ABFC820008
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:41:59 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797342124;
	b=Y8J7TyKyhmR58ctzTk1XtFC/lhdqmEoR6mpN8451PueZWhwj8blG3FONZ+z58ki0nDftEe
	Gpj7yJ49JMdXoBYRgkJnB9/0LeYWuhZNe49yeHr2lrA0Pjsp1mkkq0j/5I6q6Um3YJOy9Y
	miqeyVnEFsopIscOe9RLdA63WL3uMDE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797342124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TRGy/FqJYbmDbvMGRek8CZJr9xP7a+HNXWFLMX1jNEI=;
	b=hm/IaKOzsMD9fAhc0idIf0DwS3IBwuRZLMmpmtauFkWSwSNaVcMhxSSR7phdkZ/pfo6NlW
	hG9e+R/0GNFlsvK3yD90cH880qSzrUMsNU4sAOJpYjXZnX4kewenWpaIS1+fD/3ZSw4V6R
	hF8TitihZhjgufBkMBWr3Ky5GfTIP5c=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=none;
	dmarc=none;
	spf=pass (imf13.hostedemail.com: domain of lienze@kylinos.cn designates 124.126.103.232 as permitted sender) smtp.mailfrom=lienze@kylinos.cn
X-UUID: 4569b0aef88d11f19a56ed5b684f684d-20261215
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NO_NAME, HR_CTE_7B, HR_CTT_TXT
	HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_NAME, HR_LANG
	HR_MAILER_MTBG, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER, HR_SJ_NOR_SYM
	HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_PRE_RE, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, HR_TO_NO_NAME, IP_TRUSTED, SRC_TRUSTED
	SA_TRUSTED, SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS
	DKIM_NOPASS, DMARC_NOPASS, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_RG_INFO, GTI_C_BU, AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:611b0692-2d17-4a0a-ad96-fa6d7b0a1735,IP:10,
	URL:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:5
X-CID-INFO: VERSION:1.3.19,REQID:611b0692-2d17-4a0a-ad96-fa6d7b0a1735,IP:10,UR
	L:0,TC:0,Content:-5,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:5
X-CID-META: VersionHash:7db8b62,CLOUDID:48e91fbb603aecd79fad4c56586862c4,BulkI
	D:261215171216SDZEQX7Z,BulkQuantity:3,SF:17|19|38|64|66|78|80|81|82|83|102
	|127|153|841|865|898|1209,TC:nil,Content:0|15|50|99,EDM:-3,IP:-2,URL:0,Fil
	e:nil,RT:nil,Bulk:40,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DK
	R:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4569b0aef88d11f19a56ed5b684f684d-20261215
X-User: lienze@kylinos.cn
Received: from [192.168.3.106] [(111.193.136.161)] by mailgw.kylinos.cn
	(envelope-from <lienze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 509101218; Tue, 15 Dec 2026 21:41:46 +0800
Message-ID: <51ae30b1-5b28-413c-8a8d-e55c2a9c5347@kylinos.cn>
Date: Tue, 15 Dec 2026 21:41:41 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] selftests/damon: skip drgn-dependent tests when drgn is
 missing
To: sashiko-reviews@lists.linux.dev, Enze Li <lienze@kylinos.cn>,
 sj@kernel.org, shuah@kernel.org
Cc: damon@lists.linux.dev, linux-mm@kvack.org
References: <20261215090246.686895-1-lienze@kylinos.cn>
 <sashiko-outbox-270278@kernel.org>
Content-Language: en-US
From: Enze Li <lienze@kylinos.cn>
In-Reply-To: <sashiko-outbox-270278@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: ABFC820008
X-Stat-Signature: gmb1fyg1ne467i5ztsuqpujq5m8oc8pd
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797342119-96162
X-HE-Meta: U2FsdGVkX1+XmUoP3myxCHVAeQeTUqez2YPQMj8DSdEGQ+fEAT87nzOTsXt6fPEknbc9jP6DQYzbu0dw690hf2MbMzw0ontDnJLVzOIhqe0AGiTxPmxbXWj+u7G/h2SJ1xd++Ph7ea1WL4qbsYViqSZd8Siwy2j+BFIyl7mUC7MOireoONecUUZDJIB9zHiHcgWlRy+vaIbuhGmHrWXjZC9duvIfgI/ruiL3s8sL7jEXzOtCm9Kn2ltA2iZouzSZ2SiULxZygKbtaLTlI66MTTJ3/DzoHHshyrQepui32N2kCzpQN1IjOrXvzwKd+X2dtua85aKOdLUnMhV2PecrKHOmdMzN1fYjtZEXNwOgNayHgGmlKeqFgKmhUgCJHayszv9bHn/z5AyLooityPOJIwZUF1Lw5tzNqUp3VjEe95xkD1hasG9Gh8/HtDXKrAH/3OFg6xtaCqqGiyUC1ZjTTF/ZGUFpHhpuJ5hX6P9s8WgAytUcMbEtSYTE4Ujf9kSN6Qt7GsAAaSkIS6py411Il1lPUOtEK89U6YT5TNtk9+XmUZAZnxVwMbYo3MWYVRRL08lNDScHyRuq/52Mr3BQZccf5st4YH4LsSayKlL8NNJdTCl7ddNnmLjxwlcZZHfXBoAD3+CNLkkcPImKxi6a4t0Tkk4L241JW9ENNMaBKxBq1/92tjB2Y1DjrSVGNnYlVYHJS8EFGx3qUS3AtHsu5s2oGnp15PupkyEwzv1VJyVf92EqnGBlYonAUDswzLRnn36sH5N2kMBoG/fZkBalixIjeSfu2NSFwI0c53RbBBmO7RuFkRQRLXB8jQWtiRMbdzVCjFHGfQ4Ggnu7wMMn1VjypWl1NtEc1g2nzQP1VcACqSyGgcjgB4Wghl22iYq4ZMhpNQF2nslER3O31Zrk8WBmXiifAdlFuJ48BqyMPUfR0++Yk1X0Xe7+JaYokwtbrteWo/C/GZoYlJ3N/I5
 862x3Qyk
 p7YZyQbQvWc1GsWLDMGoqn46C6QW8BK2IJ+VXeIXDoHqhnRcwSdzWv0PzgCFcHkX8hvganC3AKTXOsT4w1l1jABuzp3434uq//3RXIq7M9ieHLi6H0eZvf59/XrSXQrM1H4QH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi sashiko,

On Tue, Dec 15 2026 at 9:12:02 AM +0000, sashiko-bot@kernel.org wrote:
[...]
> 
> [Severity: Low]
> This fixes a bug where both selftests fail instead of skipping when drgn
> is absent.  Should this include:
> 
>   Fixes: 4ece01897627 ("selftests/damon: add python and drgn-based DAMON sysfs test")
>   Fixes: 10725cd2b09a ("selftests/damon: test no-op commit broke DAMON status")
> 

Thanks for the catch!  I'll add these Fixes tags in v2.  I noticed
that you've pointed out similar omissions in a few of my recent
patches, so I'll double-check the trailers before sending patches in
the future.

[...]
> [Severity: Low]
> Can drgn_available() silently skip tests even when drgn is installed, if
> the which binary is missing (as in minimal containers or initramfs
> images)?

Hmm... Yes, indeed.

> 
> When which is absent, subprocess.check_output() raises FileNotFoundError,
> and the bare except turns that (or a KeyboardInterrupt) into False.
> Using shutil.which('drgn') is not None avoids the external which binary,
> the subprocess, and the bare except.

Truth be told, I'm not familair with shutil.which(), but I'll try it,
and if it works well, I'll switch to it in v2, so that we don't depend
on the external which binary at all.

[...]
> [Severity: Low]
> Should drgn_available() be checked before starting kdamond rather than
> inside assert_ctxs_committed() (and after kdamonds.start() in
> sysfs_no_op_commit_break.py:main())?
> 
> Right now both tests write sysfs and start kdamond before checking for
> drgn, so if kdamonds.start() or kd.commit() fails (for example without
> root privileges or when another kdamond is running), they exit with 1
> instead of skipping.
> 
> In sysfs.py, placing the check inside assert_ctxs_committed() also
> repeats it on all four calls and exits before reaching the non-drgn
> test_memcg_filter_memcg_path_staging() subtest.
> 
> Checking drgn_available() once upfront in
> sysfs_no_op_commit_break.py:main(), and in sysfs.py:main() after
> test_memcg_filter_memcg_path_staging(), avoids mutating sysfs just to
> skip and preserves non-drgn coverage.

Nice!  I hadn't thought about kdamond failing to start before we even
get to the drgn check.  I'll move both drgn_available() checks into
main() in v2.

Thanks,
Enze

