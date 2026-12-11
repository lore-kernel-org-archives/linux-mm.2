Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65957606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 01:38:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=2SM4fBPV
Received: by kanga.kvack.org (Postfix)
	id EC2126B05B3; Thu, 10 Dec 2026 20:38:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E991F6B05B5; Thu, 10 Dec 2026 20:38:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DD6406B05B6; Thu, 10 Dec 2026 20:38:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C1E996B05B3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 20:38:22 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8378D1608B7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:38:20 +0000 (UTC)
X-FDA: 85529991960.23.97FE176
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id B11F0100010
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:38:18 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=2SM4fBPV;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796953099;
	b=KOzk0WTspCYcqdjsxGxgec63aq+uf2qpXUXgWuUYOrdRv3T3BLyGBErdSOp9Vk2Hb2O/DI
	s35H+vqWsjKNR3Qm0DlWEy7wTKncmeljjNylE9IbcdsVCCVJU4e5b8+xNze9cxIS2KGlPo
	KGQxLDtkVGTnU5dIJ157XzG07KONd7E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796953099;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZZfUNpwQL4Uz/jIbbL0hVNypeQGkdj47fQX19f0PZco=;
	b=TJ6huaz5hxWX+rbxRmXOtOHWkQMJx35Or1Pi0caclW0TckT24iDN3VCNw7ByqN8VP5D7/2
	HD3lVBsh96fqB9ZRfAUvgI0vGitvqEItR/y2NwW6i1bsOD9UYFgojXN6tFa/MnEP9xIJj/
	NKl8KBwwPAF5KT06REdFXWgsq5HAIBA=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=2SM4fBPV;
	spf=pass (imf14.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org;
	dmarc=none
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 96F94412B2;
	Fri, 11 Dec 2026 01:38:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3F9A1F0093B;
	Fri, 11 Dec 2026 01:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796953097;
	bh=ZZfUNpwQL4Uz/jIbbL0hVNypeQGkdj47fQX19f0PZco=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=2SM4fBPVnUBHFWuxShaAToFXOC07LtoWzgIAA3/vYrHEm8GU3/epyHWas2A+nVUWu
	 S3PrQDSTn1eIqHGMWlm32k5v34hUv9IUC7O/tiIecNo9qG0VbynFDwVctsLUKu7xey
	 841I9RBnDd72aFg53QL9p/YQNibxwGYtozYKRvyg=
Date: Thu, 10 Dec 2026 17:38:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Hongfu Li <hongfu.li@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt
 <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, Tejun Heo
 <tj@kernel.org>, Michal =?ISO-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>, Shuah
 Khan <shuah@kernel.org>, Mike Rapoport <rppt@linux.vnet.ibm.com>, Haifeng
 Xu <haifeng.xu@shopee.com>, cgroups@vger.kernel.org, linux-mm@kvack.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, Hongfu Li
 <lihongfu@kylinos.cn>
Subject: Re: [PATCH v2 0/4] selftests: cgroup: fix error handling in
 test_memcontrol
Message-Id: <20261210173816.eb13aca920d4051e2ef3cb43@linux-foundation.org>
In-Reply-To: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
References: <20261211-for-selftests-cgroup-v2-0-2b322c75c4d8@kylinos.cn>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: B11F0100010
X-Rspamd-Server: rspam03
X-Stat-Signature: rowo619gbrcxi35x9cpts9prue157zhs
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796953098-976535
X-HE-Meta: U2FsdGVkX18azJDKKlCzfher4RTtD4WfP6fQQstWpY1S6Se2uORBteXiw13uJX4hDhdA2278cGCAFtGM/ZR4Sph+hUdlpbn7Dv5MTPxVXVAn/hCEIlmIA2iBFknP/Tm2edaEPoIV7Xcxll+6i5OcvpMGakMaMkaf/PQpXpU8qc1xq6lOvQ/fzORkVwXq2Ush/o/XBHQG+NCYUf+aiztgDOUfhzzHekHzZDqf/8KVtX0dSQz+LXRlKl3i+Rvqn1krLEibNi8SKha07UNo05m1Q0IUozWar/lFB8BwVSvGAi5eRO7KWpPSNT4aQihuYfscndy4h1SC4u7B/0dK+dTqgAyPH6bAUxMM8I1FQz3yxFw+S0prIeM6rFgkQejaweJDL95dECZm7kKLI80QBoz5BIYAH+Hv66f1piJXHTc8/Cu/gmBmtKraIDFvKfcPZRcuJbVIg+6xwn7rYWRou+t/KbSdDELhg1CQzz3U02YYkxShYo2ipDaYjArInwQZ77LLW3GoIYJeaoeCWWnso9mpxo0HG6WsORUItGdTJd0p0EntNGiVBiA5EnH8q2M8k80btw4MTZta6DNgp2sJnDV+qzJefmJxivApHD/qBMHtdsZ0uOqxwivnbNPnBfrHwiTI4JYY/8fgWtWUmMZ6yV4UYptwcZ9zs5Uazl7K1JwbYnRb8OWIWIBHTrKjzLpwPl/eL8u1tcvAG0/0UK6CbCGpeR6HXzemd27HMfeuU+cmQXGoLk4NjFp6higgyWFnoxYv0P4T44w5gd0T17mdQONFG2Nj/0+3TF+CvfLqo/LZh6H1tRQx9VxNyFSYZaj7TMCpabK+Blh6qvzbjMtGUxEKft552laDUjkr6qiC4WxnvWM6746awA2AdGdsuHxPuY36420f8eetKMV5LSktTrsj5jBS7iyGCGi51gfucHK3w3/PPrvfHAV0vWBDIxdnsllhbm+5ibuLWOoeS7sESCI
 GQpPYrJT
 v6/vmEgTzEee9oQEeTgQCwLbtgYAXmkNctPEGyJ7E5NNZX/+9brgLfO+y0f0Dcc5jmXKNpmILE+cchGtLtsdE3+vjoFOkMLT38BCpSVmjqT0accr9Hc3RzISmpQW21ubqG+WBYLitCqCZf7CKsGjgUNmh1Xm952cLwVonY5XIYCmRoigs8poPI9vSCHV/aDX60CyqIitQmZ7hASN9ttCXwFCiLyCH01TMpeSpH9VzZxVF2Co1e0H3/5v0xQ3dyYsx38wmNVGxErbEO6lB72gwAguPaDz1NBPvmPuIrEwXq2mAx2wHQ/wQ2gU2IPSyrPnSjxSEHohAESzf1QMSdUmmsbXCwHxrmbvaCdMDEo77pcVwetqIqrIbehO4Id6te8Fuy3/ZvGjA6arIKSBwW58i4dFXe57qYmrPJHg1u04/tNEIbE8C+QoWZF+0u5cRy3L4IrLq7dzkWxNjFW3ociUQb/acLrXL3iCRFLu1Wn8OWLc8BQc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 11 Dec 2026 09:23:58 +0800 Hongfu Li <hongfu.li@linux.dev> wrote:

> This series fixes error-handling bugs in test_memcontrol.c. When a
> read or a syscall fails, the error is lost and the test reports a
> pass, hangs instead of failing, or fails for the wrong reason. 

I see no problem here ;)

Thanks, nice easy little fixups.  Added.

> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Does this guy ever sleep?

