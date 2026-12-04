Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB01C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=mHbDcIUo
Received: by kanga.kvack.org (Postfix)
	id 9D67B6B00EF; Thu,  3 Dec 2026 20:43:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 986996B05B1; Thu,  3 Dec 2026 20:43:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 875306B05B2; Thu,  3 Dec 2026 20:43:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 565E96B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:43:34 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C140CA7627
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:43:33 +0000 (UTC)
X-FDA: 85504603506.23.E86C21D
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	by imf17.hostedemail.com (Postfix) with ESMTP id CB53B40008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:43:30 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=mHbDcIUo;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf17.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=wsw9603@163.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796348611;
	b=iDXaEieafX+5MLS1gPcxiVH5xjoKQDeVAvASRe4QdHr4iyPcuBTIn6jKB7BBETEmwAfO0l
	Ho+3lNoq6NW0Gpj3dmUtqDdsFwAZoeJxFh+TE1GsEPLh7mLY/PcIRaNjs/WdsokcYg9b+W
	43bkgMOvZC8wTKirUqy+/Gy62IYq8Cc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796348611;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=s6HRnNrv07OF8COP/+iYRikk80EsbYDlvD7SoWI11Bo=;
	b=e0wSn8w/fxFWorcaXLS1zMCmCdAV7L/f8gTiuAN9/Idw6uwce0jwo9Wi05theFJbeWYBdq
	CId5+nohoDgrziTaSx3i3RH5f1UUnD+e/BDyZurM8IRpmFGb8fkvwwkHkDLvZ2PLgQRhfZ
	EQpQr6vr+0xuCdTZsQeD0YnU0Jb/QPo=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=163.com header.s=s110527 header.b=mHbDcIUo;
	dmarc=pass (policy=none) header.from=163.com;
	spf=pass (imf17.hostedemail.com: domain of wsw9603@163.com designates 220.197.31.2 as permitted sender) smtp.mailfrom=wsw9603@163.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=s6HRnNrv07OF8COP/+iYRikk80EsbYDlvD7SoWI11Bo=;
	b=mHbDcIUobLFx3cvm8HKbfwmFo2DaltDyH+28/IpgHt40nRFbY8RmgrYk/7hqHD
	McqEnlx6XjBM0syQ0OXzEGmxXqQTA1P1Jfzxt/R00SL6EGIQLrAhcIrJBV9ByuVX
	uBDN86MIvVrASj5Ze7mY311/0MKOtj2jFO8b+m4Z4GsDY=
Received: from [IPV6:2408:820c:8f88:f630:a0c2:1b1:fe91:f52e] (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3Dw+fGhJrovPkMA--.14990S2;
	Fri, 04 Dec 2026 09:42:56 +0800 (CST)
Message-ID: <6164d115-448b-4649-80f6-28480b123ac0@163.com>
Date: Fri, 4 Dec 2026 09:42:55 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/page_alloc: Move PF_MEMALLOC warning to nopage tag
 in the slowpath
To: Michal Hocko <mhocko@suse.com>
Cc: vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
 brendan.jackman@linux.dev, ziy@nvidia.com, akpm@linux-foundation.org,
 chrisl@kernel.org, kasong@tencent.com, shikemeng@huaweicloud.com,
 nphamcs@gmail.com, baoquan.he@linux.dev, baohua@kernel.org,
 youngjun.park@lge.com, david@kernel.org, linux-mm@kvack.org
References: <20261203142306.468748-1-wsw9603@163.com>
 <20261203142306.468748-3-wsw9603@163.com> <axGlt4RCRwaRDND0@tiehlicka>
Content-Language: en-US
From: wangwensheng <wsw9603@163.com>
In-Reply-To: <axGlt4RCRwaRDND0@tiehlicka>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3Dw+fGhJrovPkMA--.14990S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww47Gw1ftr47Xw4Uur43GFg_yoW8urW5pr
	Z7GFyxAFsFyF9xCwn7Zw4IgF98Gw4rJry5GrnFgr15ArnxXFyYgr1Ska1j9FyrJrn5J3W0
	vFW0vrnrZ3WjvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pKjgFiUUUUU=
X-CM-SenderInfo: pzvzmliqt6il2tof0z/xtbC+QEOFmsSGqEy+wAA3r
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Stat-Signature: jtiooq3ci519m3a7esq1fqsmtthp96t4
X-Rspamd-Queue-Id: CB53B40008
X-HE-Tag: 1796348610-635974
X-HE-Meta: U2FsdGVkX1///9Evldx7poaK8mw/Vz5LyGzcDkN2xyzvzbnXbPd8cnkugUFiqZphuqNUtrgCEOsfMEkq6vFa64OzlNslB6bpeczPt3dsjcWzECXzFjpPY1f0ggmw1kaLE4TFGhr/mBg2vnMPom2vvEuT7Lq54/M5N7tnaoAM85R/y/yR9PUBD0e4cmbgpYjpcISwHx0L0xHo1C9WApmaO5O4SETftK8pn5kaVe6rxvJMVtOe8DCEtxU8tFWClUHnsRAk3q0SdVIO493BNV086arw5cRTBgeXV6t7gouybuLlPCYZHw8RJxur/XAdbhf9PmAh42yfVXKlgmqJ7PKjTH4ZTRDoA43To9Khg8cg1EflEUpiAtAMEzsDn4Uwoz9eGXIKLlypEzV0B8e49dnxZzeeZuxivEoG+uhEIXJ2H6Xfk+KEV9mr2xcHFRBlUkqLg9wJo2pSSfzQ5T4PrrD+FzK0w3lEtW1p5IL8PQQoYzNtkglkLdNG/g6v/lVL2hN1nBHPzNPDTXlQ7S21vuHC9+1IL7Gy2AzZGs5bLJRP4LtWB6nKstmud3QIfpAezF9RliFPALquGyCk9Mmi1HzyALHAetYwNuIsokYfdEQAwJ6b1Ajrads5jr7cD+xg70m7/5zJwSieX6Pwn7oBqxdFCuCpYAPCOvLGwAf1xvBMWXft+WmrR5ycQgC2QR1Vxglmoshl2rSSBQ99sopPOKFY4nA9ASaMcbQhCyscSFjQikwomWue/T+AjfkuCWGaOZGpQQljODRuPVhKI343IKmJjYgpTXwK0ilvY6bvjEWOQuKebvxGfdrEILT1LjktNWTb8ihSeqxC2b/xRpWwQZvUoVQpitL99AsR2sVsIDmBQRZyj6TcG7naCp+3rofA0AYjRZc3t/UOyw6hAz0svjdMHRF8CIyO3RDxiyALJM2suxZyKCK2oj2cGkFV+lRM+bEp/aimqDanqNUJoBi/gEZ
 3Vl0l/4W
 aoSvaSqFhMpqEqPCSI5HA2K0dYbq3+8JjzAL0tHal08zFQPzawSSPWZPvorT9ztyz+koUXo857aeV56hXx0GN9oeM5OPq9GCtojoEHKRE7KUiQ0bnUPKxTePTS4i7S332XTJDQRDI+6CiNURhWWVzv9eaYehB9cwFfAk5xMK7I56T+0OBdirUFzDv4Kq3bJzd/9YnePzMuT7qKZ8VaVQvf8COTwhOPtTXMse88zYO6gLZ4l0as1Q9JirJayZweT5/QA/3EeA8JgwI1G9S69TqzYOct8ErzMMzc8x4DLF30XH/kkbT7bY/OhdoDI2qTjB097U7CK/pfWWSRExG80z///JK0KUBMvzEGmAU1gwD/ueE9q51ymdRvvVFnnUp40/1LR9MyBBObGQ88WijbAHR87Y7LHnd8oVaYEAbSupZkl2e4FryZqV5Um4XQV53EM8TTTLzyZt7g0BtfDwb+CO/7CDnvAYbQTfhoHy6dSMU6JtFsg0K4tG8iWmbSKVere3L+zw3vRg3tLvigFVZ+9oA3Hitnc4sGCo9OJJbgrUpbh8LwKVUVmUAHEHeLGU17dNQwhdtQwB+sgL/UGjRqZlprE6okZ602iH4A5GbpHAxnxFMYWBGRVkg745BlO1Q+qCX1AwOjCek+scfjxz9rOyg5dBe6b0yROf9eLROLtTYnGh/sCk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/26 01:24, Michal Hocko wrote:
> On Thu 03-12-26 22:23:06, Wang Wensheng wrote:
>> It is not uncommon to enter __alloc_pages_slowpath() with both
>> PF_MEMALLOC and __GFP_NOFAIL set during memory reclaim. The original
>> warning was placed where an allocation attempt had failed, intended to
>> alert about a potential silent stall: with PF_MEMALLOC, direct reclaim
>> cannot be performed, while __GFP_NOFAIL forces the allocation to keep
>> retrying.
>>
>> Commit 903edea6c53f ("mm: warn about illegal __GFP_NOFAIL usage in
>> a more appropriate location and manner") moved this warning to the
>> very start of __alloc_pages_slowpath(), before any allocation attempt.
>> This causes frequent false positives: PF_MEMALLOC allows allocations
>> to ignore watermarks, and the fastpath only checks the low watermark,
>> so the first allocation attempt inside the slowpath is likely to
>> succeed.
> 
> So essentially you are telling that we shouldn't warn if the allocation
> just manages to succeeds because there are memory reserves available.
> While the intention of the code is to catch the unsupported GFP_NOFAIL
> use from the allocation context. See the difference?
> 

Am I right to understand that __GFP_NOFAIL must not be used together 
with PF_MEMALLOC? In ext4, however, many memory allocation failures are 
hard to handle gracefully. Meanwhile, PF_MEMALLOC is set within the 
reclaim path and has no direct connection to ext4. This rule would 
therefore couple these two subsystems, which seems difficult to adhere to.

Besides, it does not make sense to emit warnings when user workloads 
remain unaffected — I believe this should be a common understanding. 
Hence this warning needs to be addressed. Do you have any alternative 
suggestions for this scenario?

For additional context: this issue occurs on an embedded system. We have 
very little free memory, the workload is stable with low memory usage 
fluctuation. The same workload ran for a long time without trouble on 
older kernels. On the new kernel, we only hit this warning rather than 
an OOM.


