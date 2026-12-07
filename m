Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D186F606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b8m9j2fx
Received: by kanga.kvack.org (Postfix)
	id D85556B05B0; Mon,  7 Dec 2026 04:36:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D5D6A6B05B2; Mon,  7 Dec 2026 04:36:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C737E6B05B5; Mon,  7 Dec 2026 04:36:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 940686B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:36:57 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 177AB1A088D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:36:57 +0000 (UTC)
X-FDA: 85516682874.12.8CF1B6A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 5DAB14000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:36:55 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b8m9j2fx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796636215;
	b=mFeND3m9/v9LqFHHdOFT945G5A/hX/3T8SU2PtL7abyDhUCL4Bb2C0IPksHbnPkeX+fDJG
	GyD+3BzW784z78wni8yoR90RA8Fmne6BbUprTjKHO54W07HMh/q0CIc6ShiPyYytrif+/S
	gyoctVPrmRTxgjYOET/c6mAsBbUpLiM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m/S8us4seGuL8s0vvOpr02sS992nWfNLwWbICgtXqtc=;
	b=FHTiFSTPwe1rLCsAgrXFQAKFiisx59L0NcKtdh04rh+7WnbPF+NJnIW8qfaxoko0e4Nxr7
	5LA5V4cnXAYKphoF3HSNyGO87rULaiIwQmv9lEhmtDtIKGs01V/vR96xhfGbWLUC/bxJzz
	ot/WqOa98UTWm9hLTAzoFKjRcnv2qxE=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=b8m9j2fx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D3CE2605C7;
	Mon,  7 Dec 2026 09:36:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66F681F0093B;
	Mon,  7 Dec 2026 09:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636214;
	bh=m/S8us4seGuL8s0vvOpr02sS992nWfNLwWbICgtXqtc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=b8m9j2fx5cxAgMnAPU7QUPuVCVYSUdgS7MoVJB85rndjc/MY2NkKIQx8YFLTgn+hM
	 uM2RZQ010rhL0wqgnI8ir9DsLZWOKsH3R9AwymGwvCa74UAlA1N9bHB1Yt0NwHJ8hL
	 nmoHTXJx60pj15RyztBWyBaAMHS+tmO+Hq+4nUnGdkMOLffv6G7YMMwEfG7qqe2Rtq
	 yZCan8NJCQ4apCxf5aA43HxSa3CNlaI+YuBdUnW9CpuFLoIQCTm0lkd81yZ2YMUyCV
	 R63rZ9IMWtaF42O2XHAcAJBG9ukEXmvwooOtPrpJRIrJ+NYOZ5GmS+qJfW+zBhicJz
	 2uwn5i9Qs43Mg==
Message-ID: <66478b7e-d265-4842-b20e-76985341fb56@kernel.org>
Date: Mon, 7 Dec 2026 10:36:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] OOM on unmovable kernel allocations with large free CMA (no
 non-CMA -> CMA migration)
To: tarunsahu@google.com, linux-mm@kvack.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>, Vlastimil Babka <vbabka@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Pasha Tatashin <pasha.tatashin@soleen.com>,
 Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
 dmatlack@google.com, Chris Down <chris@chrisdown.name>
Cc: linux-kernel@vger.kernel.org, Zi Yan <ziy@nvidia.com>,
 "Liam R. Howlett" <liam@infradead.org>,
 Suren Baghdasaryan <surenb@google.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, David Rientjes <rientjes@google.com>,
 Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
 Kairui Song <kasong@tencent.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Wei Xu <weixugc@google.com>,
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org
References: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <9huzfqwent4i.fsf@tarunix.c.googlers.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: td6s3dgs5zyeon3xt6ou7oxzeiw4h5fq
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 5DAB14000C
X-Rspamd-Server: rspam07
X-HE-Tag: 1796636215-159814
X-HE-Meta: U2FsdGVkX1+4Sz+D1Tg/EXYc844/ZejEnkvte62HslDbjtYNbKfI6L46elsboT2qlkQdVpwRFZxjcplSZ20yJDBCJd2rwHJp8Ii3tPOwRkRJunctVt61Z9Kn5k3xP83TTPHPxoOXZJZeYZbIXZAr3HCctyzFNXdqaUpwPXAPO+OOlsOYJ4H+z8cvaksrTuwuqfYJYrKms/vc+gvY/y6Vkp9M7q9xqLOnQvbco9mdLq7uTGk/G+QoCtEdlTNOTOqHWl/MlURgo/CHtJRKxNY0w1uf4pN5BT4/h4IH6cctM0O9OIDYjrcTna0cOPouZpkkJ27B3vcF1n3p5p1WH8BES/LEo/46uibpVms5aPe1oQWWjvQy37uNEAEigbKJA+WTdEqHwez2+tnCQ5nX6zYvp6C8Y4ESWAs/VLrfL/aKbiXryvpRCGjHe7RpSOq06Ca7YUqKOVdXaqCoCnYCmXWInkwm9FOdGeCRuV4s09YC8YAcxweXk4OVh0lq3Vg6bqX5S664mJYqg3U36znaAx9tgNrH6rmR4JagtlZaIfePRtrcmCc/6k187PpZXyzSv17eSXUCcPjogxNx/WhYyyhfckQ7AVPfaVGnxiY8ZlvO63/F/pi68UJZRKExB2crgJTqBhjLwV21L9QtZOY3h4yaYHVgeJfAvc0Q4I79ubYzjl+6H3kKqsyVQUzRNCri4g7Da9/HAyoE+nWE0svst+QBX4m5Cw9FboCtTA5lVeiz7pv9fZzIdXuMPkQ+vNBSf2RmUu41hCfJHND8YreYoE423kmFYS1m8smcyidZpHW2OO1ooIfY8CshvRhH470R6sprJkH80RxsIlvu/TF4cwaBWFXNoeFOpnvrCnNHjJtUhW/TilZ70vlQy6HWUZJOwadzcLpsyDwMLueD/XzN5wmtHO3SV0hokXv6NRTCzfYFRokFbs+/7M7yuHijmYhNRZm6tTA3jQn31AUF1w//igY
 3V0cC5Qz
 8YsjzPlsO6xrxpg2VWCwVrp4QO2n5uJ0hJrEckSMxlDK26VvEjcMCXwbCsqqC7ylY1FN9/Gm39jbovAGQAlzKV8LSTIimFTMq5BAqJ2yzT+N51RKrzvDhyLdOSDinniEJ9/3X29+VaKXrWYRsE1al3kEwCIpUrF082NAui6X2+wnVbpALYiOFdKStSTcr1SlGs0AkJavLDRUkKqqfsgLYz4g/vNQ4hR4av2d1nomE/7F0tEXYVfbmN6FF1Uxik1Vexp4ckxJAJiYWBJ1P9X2NICFLnmW7oVW49e8CyF397/YZeb8mEJOMfdL9jzoQSudYQXdNAjXTEI1cEQm63B6RaXcAVNB/BacoODI7XriBj8UZq+GhuELRXQFsRb48e/j3Ud6LPfRcAHVIhS5wXbm/AYLFxOISsi63fwtEKyJBcdcUyT7xYR5RBknDNvR1gI+qRW2ZPpYl5qB1yVwsQr/3JopW6xS/Vyu1A/SfP0aMhuHvyAU90hIEQAfSMtRKb9UWmKE3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 18:58, tarunsahu@google.com wrote:
> 
> Hi all,

Hi,

> 
> I would like to start a discussion on whether migration of movable
> memory to CMA area support is useful for others or not.

BTW, is that also a problem with ZONE_MOVABLE or are we already migrating
movable memory from ZONE_NORMAL etc to ZONE_MOVABLE when we are tight on
unmovable memory?

Or is this really only a CMA problem?

-- 
Cheers,

David

