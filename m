Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0B612606A6A4
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 09:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGkspmdZ
Received: by kanga.kvack.org (Postfix)
	id C67DD6B05BB; Tue,  1 Dec 2026 04:26:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C17D16B05BC; Tue,  1 Dec 2026 04:26:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B06076B05BD; Tue,  1 Dec 2026 04:26:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 89EBD6B05BB
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:26:13 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9DDE51A0CB2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:26:12 +0000 (UTC)
X-FDA: 85494882984.09.16D493E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id D8CD340005
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 09:26:10 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGkspmdZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796117171;
	b=34s185Xus69LoEmKPHqTk/v7OKFBWkZcObJO7+Hfn+lwG80GTnSrEAdZTLH0T54HT87Q9g
	8j/SWeDXECKNWd4R21r0AZsvshSo8/cs+cBonWJJgNxRG3XFgHtl2Z1m7nGUuISLvCyeK9
	d/eSG6yhNp75SFfSbYOGnJSEByfmguU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796117171;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7Ut8V1N9vGgssHKusfnQRsHVechh2ITJ1loS2nqIJ6s=;
	b=XfxmJGZSAf4HFpk5sNVVS+mAO3CvNzFEQFqbQ2s+1NjXwsQwFrgQmXj3rg/TX0+o8iFo6o
	pODrMKjn/T47tCvJhWFviarpRo5y/rljQw3ReG9Sxb+RAbX2asqIFZsXtpUySlnLkf+VWN
	DPenfdV8A6PXludq6blo432znAaOiac=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OGkspmdZ;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 717A161938;
	Tue,  1 Dec 2026 09:26:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8C931F0092B;
	Tue,  1 Dec 2026 09:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117169;
	bh=7Ut8V1N9vGgssHKusfnQRsHVechh2ITJ1loS2nqIJ6s=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OGkspmdZJw1LG9I8rr8840P2QuNbcmn6YNyxB/F7mGUWwiiVSFEZZHHt8U2Xo9Yes
	 lm+RmW1ReXhfaNgiBzQSeCdla6RegmGSiPrrpO3SMlpQwE5h1WmARBlhAl64oU1nvU
	 ahRkynewYpqiZGmtsmVLlH7GMLpw70uiPTc6gz8RicXy8URYQX60H+SY6G2Zrn0CeX
	 OJgwJw9l106Upk7JT45WDhitadsQ2oWRo6EEjGKJ3xFD/bcJui/PySpVK0g725elYy
	 6XnS/tgbFVig5/TqpBjLMPMu2Hn/vPNDP+wvxdfTmDt2mkV4TzMpPaj64T20i7EjsV
	 jZDpvhDpaUMAQ==
Message-ID: <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
Date: Tue, 1 Dec 2026 10:26:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
To: Michal Hocko <mhocko@suse.com>, Qi Zheng <qi.zheng@linux.dev>
Cc: muchun.song@linux.dev, osalvador@suse.de, akpm@linux-foundation.org,
 azpijr@gmail.com, lance.yang@linux.dev, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Qi Zheng <zhengqi.arch@bytedance.com>,
 stable@vger.kernel.org
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw6PjVj1Z78xpqnF@tiehlicka>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 6s34mo4mo53pjoxa6pznepfmcj1fqquz
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D8CD340005
X-HE-Tag: 1796117170-951179
X-HE-Meta: U2FsdGVkX1+AbFK2KzyBi22NEcG8kMfcxdnNmGqjvGO3rdo3Upz2ULcvJdQqYGVgUb5+XBjlBf24QjhNhYONY/RwBUXfnKUGmgD2QFKY49R2RRbTFLjdfhLoaRgdl26Akn23Ay6b8wdf+EFE73khQ42LFgWnfB3WxI7rEjMSmCfPaDrHfR8CySGpdpUScOXoQ9hs4N27RmPrjksPx9thpe7p64mBcYoHf0pbH1nGpBO6RRJJ2lvSOusyzdM3m8V3gt6JS/KSo0YpYgRpjoUJtOlRmWatP1mTKHHF1NqObK3PVcNMV+2mzFB6e1wjFOzfpu99gZEP9AU3MwZqstI/NNOZw6tYQ72k7nLJ8Bgh6oculG0LQ1SylqYMhdPkJFG5/dk0t3L55HUdr2R7ZUih6WH5Pavf8Yru9Ix3Fc+h+2CPyiRHT861edvfRQZRTYNKSf5Y9G9w+L09Al55k5Hnd6t+iaiNV9j9axybsOeHy50xw5PzYq6nFmQ7lowywJZknJT0w8qj7Ri7FGBjl77tht0gRPAPBO9uhYPq3TTkoSSo654cbogOXRVezRT9oKt2WxqsRexL4bfGTrqOxByf++rQSneuSjd0ab3ntFzjguTrLog4t2+AvXfjTtZEXMX4s/JQBlvVQExwZurM0FVebHRBMgPdj+vVFFJKP12Ub9D7lppL9m7bx/7tVWj5XvVQBItuzZWGwbRet3NPVbyIfXcwt0ooRS1P0lm0rXYaWvsBSv4rT9Yx2f8PQaLLn/il70WPSVsPoU9kYOwPy51GUnv32iPMvjFNI8zY/+3jqBeafpTOP3Q3tD9PY7z2ZnU7CPwvtSCkhLK18sYAiHWYsldTFbJaPfncUuTA95TsNi4Mmxi1PdDv7NbE/6WOtQIhUy+M6DlVHjmSR/EkEhhIQMQSeHzWHYPBko/paqk95UOSqVFGiKEyXHPfentCJNGN1aoLHu7uf7ct8MaEgyC
 bpF/wB0J
 3XhJMQx58P8Rfl7OxkoY2Hbkjk6L55KbMipvUcgZFRiBT3dPxuDxVv9oamjEC8lemWlOnSiqW1wg6anc9ujpTNbIikdjcryoJvFxEx0N5mokY4ymBY4ZivkAe01l2EkcWMcyeG3hRY5FYMoU//Dnc08P5UD5u8ZvEl9saUKXB3vf75GmfutJ5Ogqc/jJtqk/18wT/F++zPQb3iNMoK4bmbv0WGDMuJRTfoD0nM53e43wWSf8l29mQu8/V4aq5OSuprgAYePtaJVgn6/4FuLXlhau6ldEGl+1Kh/0Q3nxoRQF/IndFQk6PIPF1ZmV1IQVP/ePCEtnzGYEwp68z0xfmxaYmKXugEZ0FH/evhIGBP9LrmXPDJew7x65lHIXgX/epylDKbhXp2V8+Kr7IKzPXiKaTp5R0DBYtYxfgqTYPp/z05PvS+6cUV/E7/s8ah9kgZn8fMCHF4Lken1uwdyXMnGQtZzEcAD8d6qXFsuRqYGIMXNnPBJ9FkyIDdhoWBRVxJlfm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 10:12, Michal Hocko wrote:
> On Thu 05-11-26 12:07:44, Qi Zheng wrote:
>> From: Qi Zheng <zhengqi.arch@bytedance.com>
>>
>> Long-term pinning treats explicitly CMA-allocated HugeTLB folios as
>> unpinnable, causing unnecessary migration or pinning failures.
>>
>> These folios already own their CMA bitmap ranges, and memory blocks
>> overlapping CMA areas cannot be offlined. Allow HugeTLB folios with
>> HPG_cma to be pinned directly, including in ZONE_MOVABLE.
> 
> Sorry to chime in this late but I just learned about this change
> recently. I have to say I am quite surprised that long term pins
> failed on their own cmas. Is there any actual usecase to require those
> to work out there?
> 
> I have no objections to the patch but I want to learn about why nobody
> cared until just now.

I previously had reports from people using hugetlb_cma for backing VMs and just
wanting to use vfio for device-passthrough.

-- 
Cheers,

David

