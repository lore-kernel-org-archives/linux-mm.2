Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EDA60606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 06:22:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wifB5JiW
Received: by kanga.kvack.org (Postfix)
	id 0E1986B05B4; Tue,  1 Dec 2026 01:22:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0BA8D6B05B5; Tue,  1 Dec 2026 01:22:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F38DC6B05B6; Tue,  1 Dec 2026 01:22:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D07176B05B4
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:22:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5E310160D7A
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:22:14 +0000 (UTC)
X-FDA: 85494419388.17.79DE7E5
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	by imf24.hostedemail.com (Postfix) with ESMTP id BE05F180003
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:22:10 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=wifB5JiW;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf24.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796106132;
	b=UiTEhdVK6AGrP2d3PGY/s5x7jIJ/Zk5HQ59ftJ1cc7mXVzGs/DDod4L+aWhMCJmFrXQru+
	h0Gfja/Ab7PDGWN+lnKPlKLhmdksvFsUwX/uSRgoAm06d4u6mbUYLUbpjePlTDtW7yhOYQ
	alPcLLzN1IAbq/WczKOZTGHQYaWYthI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796106132;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YCSgQi++PptXUFTgtvNyyIR4YBJC2Viw6NkMRb82Ud0=;
	b=KFOw3mOCSF4Kkwj0IAfCxDadvNZn94j/RXv/7XMqJESjOQgwNzoNt3yp113IdJpUIMgiS1
	W+PqAkNAUhNV5bTRh7vslqunnnzKxk9iuXVCv+yB+l1RhUuIA0mhaiyJoF2G6gLOGC8nyt
	dM4+1t9qkiV+MsS1Vk4i37PhULxIXLQ=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.alibaba.com header.s=default header.b=wifB5JiW;
	dmarc=pass (policy=none) header.from=linux.alibaba.com;
	spf=pass (imf24.hostedemail.com: domain of baolin.wang@linux.alibaba.com designates 115.124.30.97 as permitted sender) smtp.mailfrom=baolin.wang@linux.alibaba.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796106128; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=YCSgQi++PptXUFTgtvNyyIR4YBJC2Viw6NkMRb82Ud0=;
	b=wifB5JiWeeA5CoRUNlm6UHUxOVTUMNraNYHXG8/E3IMsVaDUqW8TjPrQGoHSq6u5tauChXltZWk+hPml4eUeEudBHbKOMaxWB9qKLKr/3l+CBHs6QKJRGP2lNPfjWdO98InBViCvPcoe85i40ELc8Z7UEahO8p7twOIAJUYoDGU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R311e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=9;SR=0;TI=SMTPD_---0XFultkz_1796106122;
Received: from 30.74.144.135(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XFultkz_1796106122 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 14:22:03 +0800
Message-ID: <40fa1a45-0347-4c86-bc64-d28be565c52b@linux.alibaba.com>
Date: Tue, 1 Dec 2026 14:22:02 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] Documentation: tmpfs: document casefold option
 constraints
To: Tao Cui <cui.tao@linux.dev>, hughd@google.com, david@kernel.org,
 akpm@linux-foundation.org
Cc: linux-mm@kvack.org, andrealmeid@igalia.com, krisman@suse.de,
 linux-fsdevel@vger.kernel.org, Tao Cui <cuitao@kylinos.cn>
References: <20261123051629.2547645-1-cui.tao@linux.dev>
 <20261123051629.2547645-3-cui.tao@linux.dev>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <20261123051629.2547645-3-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: f9t7pinoprhdrb79p8t57cnyicnsw5ok
X-Rspamd-Queue-Id: BE05F180003
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796106130-212281
X-HE-Meta: U2FsdGVkX19fiq4UleJIr0NkMcjxOcOmEKqB2FmE2SRssHlzsbHQmVraCFk/je4tkW+N3pL8mJaT20fkqnuIq89yHP2b4LECqaY5e5NnF/js8ZXuvzOgU8wHAi+pR3+JS/qgdypZQTT+ccGC9guHlmXKykP1Ga4+BDfiS9EYWxJtJbezQRe+212tH9QiGIU2QNEveDFxIwoJHMmM4pqVd8ilPDK4tg9uahsBF1mfM7IpuM62Ogj96xIgvuOnOIedehaqW5Fcpq/EOubJF+cOB3i3AiUpaZYVBknshq5VqjD5hA7ifVU6Hnq3/v17H8/v6o8K2NMW6nX6+EAHtBnGULRQUIFbjSnlgFtJFnXs2CyryTqEsNBiwT2u4yxqzPFdo6z6nRxGHcJVnOy9pLqoNkm5FTzYduU2hmpX2sF7kWe4gYUrLfbDvAI3SFJo5MtclnP18gAGennK7d5OMwiV3odOlve4Z827Rurryr2D5ioRGeFn7PsPFAQViyWcivho3r8m1Wtk37RgyI0n9eL6mOuTZZAhYd8/HbNntJAgaKASBwRI6mTNoHKDC27qLDhZSMD+nkzMeJXRAymGWEfTPYSDVYLXM/gT1cEdgj0XWG8NbUxSJPiRdpg3cELH8qb4U/s5yJpv3Wk1SZYySg4Klia05E3dA41MPjNnSyKPIBfM5HXMOjuJF4eLlK0MQxPn2k9lS4lvNRWNtbd32xqUYfXPukIPNrPOVlVng4jP4yJFP8ezWfe3pKD32c9u699lNEy8jmtKFZqkuZ/mOC1tmJzUehFQHAw7/dDFn2a08+QY+ZoHrhRlBMNvRAehY1/349UdeFcutOG1GNwQmeb3My4nv2p3lqOYkMPGEH58KE43+8rPk/mSpMwntiMb/cUUXaEf2wB6yM8ZHiTV16VYyqtc3izuibeCqccle/Qa9c+J8KJwDyvt0zmFxIUGIG5tpdPn4Kgdy4PnL1KRWyC
 4aunneKe
 a7oyNlcefvCB6yZoGCQgkzemPcv0XPAp/VYtMeReaKYHia5mFbXs2HTdLH2TyDSCm1wATTKI5+1mxAybCtVeKufoduIxk+cuiXZkdV8HF7uq1p2eLSbcVc2a/vRYcklzC2+CQ/tyV7I7K/DcEBg7mHNokoLN7xYjjfy83azsugenYtd0RrNAT7IdzBJr2IDI1V4Ue5z3CLH0PK348cTuYjVzmRZZKqBjIue99Sc+fAl24eHXxBzfqD4gnTI+yZo7mgVzYdFhbCNZuiZHZE73F7vvvgOF+tLMmGCw8zMnLZxxIK4L0c4V61lLZFnWaS+cbcFWZbR/Ib8ff7UekxGLxxFodH6SDQybq/h5OKrEBUQf4P7nj6N5lhhu0qxDdBXKOixuFI8Av+T8gPN8odnD9euRI2l935V16pYzmKMdmxqdsej5jCEvl8nAiDxSwwge11AgCR9Lc1fas0QK8/PV03j3drQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/23/26 1:16 PM, Tao Cui wrote:
> From: Tao Cui <cuitao@kylinos.cn>
> 
> The casefold and strict_encoding options require CONFIG_UNICODE (both
> are refused without it), strict_encoding must be given together with
> casefold, and availability can be probed via
> /sys/fs/tmpfs/features/casefold.  None of this was documented.
> 
> Also disclose that both options only take effect at initial mount and
> are ignored on remount: shmem_reconfigure() never looks at the parsed
> encoding, so e.g. "remount,casefold=utf8-12.1.0" succeeds without
> changing anything, the same way as the mode, uid and gid options.
> 
> Signed-off-by: Tao Cui <cuitao@kylinos.cn>
> ---

Not a casefold expert, but this looks reasonable to me.
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba>

