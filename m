Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C4515606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7bXcZ/Z
Received: by kanga.kvack.org (Postfix)
	id 7AB1C6B05B5; Tue,  1 Dec 2026 05:50:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 783036B05B6; Tue,  1 Dec 2026 05:50:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 698D66B05B8; Tue,  1 Dec 2026 05:50:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E4BCC6B05B5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:50:10 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 2DDD51C430D
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:50:10 +0000 (UTC)
X-FDA: 85495094580.05.E265934
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 7740B4000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:50:08 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="b7bXcZ/Z";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796122208;
	b=MMMMt1mO0OMBuJfCBRdoqI9GmVV02xY1T8RPh40A43x8+Rvq6Fg8iFWw0bbWoK3SQ+YkXV
	iD4C2VSrC8CMLZTefOxvf7EchOtQJv2GZ1f85CFkm3ixv6yamMkakW+JKB15py56JIGgsY
	Mf73mLVAXBIz5m7v4WFq03/5IJe3584=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796122208;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=C6R80F3oExCFoB9ZQ73tLBkoCU/eH8QJjivMX2n52LY=;
	b=IVpdrxIoPiCyDN0QQC+YfwOiit0zOWFCR8CN84DMXJ2hgMVrdVPVMYVY62O+gy8PF5qeo+
	S/wKxzU0CP8XwFaqRG64PJjHaZhze+gNR1fr5THB1J+Ipe37uTXv2/GD8aFkHVr6YvC/M4
	TnBvdTTy3b15B4cDp+ZDgBPa4t5kcQ8=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="b7bXcZ/Z";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E45E560CB1;
	Tue,  1 Dec 2026 10:50:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E04B81F000C1;
	Tue,  1 Dec 2026 10:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122207;
	bh=C6R80F3oExCFoB9ZQ73tLBkoCU/eH8QJjivMX2n52LY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=b7bXcZ/ZyVwfxW4vrqZ2Mchp5fJXMf+hJpMeZx07pS4SZJ3DPX+ipeC3V2djHUGl/
	 +IxmYBpUC3nDOW9OpjZOTFHKn4Gi0IbKmb73Ov51NMYL5u08qG2AsVO+FEfJkfl2D7
	 lp/asfrcYHlScRDYG6K2gdlV41DzzII9AjpJPImSP/lNOH0OfvTTAAeDmVZtWt7pdC
	 DtFSfKZM3owFbmV9JRCb1DE6slmqVpwKatuLC3Tvj8P9+AYAnc8ltoq65Kdb0Nhaqf
	 bkbcoPh5NkA0hXsJuCkeHpaAM8KA5EnPMS3acSyYjwnvlJKKSP229GpKKRQIoxWVop
	 9eQ6zhbchDEWg==
Message-ID: <3eb941b6-6cca-435b-9ff9-ad5aa044588c@kernel.org>
Date: Tue, 1 Dec 2026 11:50:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] mm: gup: allow long-term pins of CMA-allocated
 HugeTLB folios
To: Michal Hocko <mhocko@suse.com>
Cc: Qi Zheng <qi.zheng@linux.dev>, muchun.song@linux.dev, osalvador@suse.de,
 akpm@linux-foundation.org, azpijr@gmail.com, lance.yang@linux.dev,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 Qi Zheng <zhengqi.arch@bytedance.com>, stable@vger.kernel.org
References: <cover.1793850539.git.zhengqi.arch@bytedance.com>
 <818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com>
 <aw6PjVj1Z78xpqnF@tiehlicka>
 <a62c7f39-3638-4e2f-90ae-a8907c7938ea@kernel.org>
 <aw6jtnFk2fZi99-H@tiehlicka>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw6jtnFk2fZi99-H@tiehlicka>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 7740B4000E
X-Stat-Signature: mup5mbxr3nexjm19gwg69tmtsmtfjbah
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796122208-728836
X-HE-Meta: U2FsdGVkX1/9L8iJXHF+2W7RGwqwyTad3VAWZYHi7ypec3/BU9vxSFTLHR96DgMy4RvaL/GIXQ942iDsbJbdcDzHecFJtE5jF6IV81X1RtF1vB6KwZ9a2XCGh6jnQojqyaXT+hB+YP0/HoQOq7mFEhqV6v4h3zV7gyuucWKflRSZSNO7GPNWq6rYCZ9OvXWwOuudt/OI2+rjqaFBg6Qv2T1DgYwy5EmfUCoFcbN51e60Gwn/jHMa5JlqjNJLWqJ4WSjJyaAzz4oiPhdlydLAXzWDbV/gaYwoUZTOTcBgJWQUU2ohSA9fbQtWBh8kBAdCEY/8x9QELjuUp5+BR643WTc9IzzpvSUdYg1goPf4QqteA0P+DJdcph7mEbHuJCxtgDzAOrR/5Yy6AKKJdqwO7c7pOWkLykyVVqEiNaNMBuZ50UEqpfjh9P8Vr5uLUo+y8rpRc4CkL3J0bd+93mVC1a22vozandKMKFlZcjXJ5LoGHYcCb76rwzwrzwwfaXTUUugnY//emee5MkVyRWLK9t+q2SmexOJewflWT5C9x7oujUDQ4gYyuHE8ONpxIznO/tbX+X/nrcbZI+7jneMzJjliNsWiK2tri+rdVrOmeAZPwqiFdM0X9ZWMqGvrP5zXMkUgPhpqpRcIT2fa20tASWB5ndBq2xYHXOeGw+h05oUxNo3sOC8qxrqZd/32ktBdkE6toTlZxSvPwoK8xB5NhjINVJ56lBiYvei0A579ojLo/iAevXXmye2epKV76w3LQi1a31i85bhh2JQoXesPFedRMLLHbXsfqlvqAW/DNm9rve6EqApVSoPm7+S6dq+PH8eKXBSWy7JckOGJnGDwjM++G5sxA9tKytrNmslVmyKl6pNZ4tDTxe/RCX5EU2EUjhIAn5EvPK5YeuLNWPb+PNE1qGYv9Pw45vnqnpvP2Vv6pvK3MNKzb3HBJpMEOXEL6el0m005EcwjejSl97X
 aTqQkcBe
 6QtjwyD3cLUKjwjA3k2qIYxIpw0qgpx9MzxwObbigmxF2iNpnd/rwgix5oaaH0iiwHimoNMOF2ZWgX6l1v3q3j0xWEwwUy/tPmYlLskxgO4dYNwKTXcmfyltDYeXk2S+z6pdkRGzZ42zNvfQFUrR68byEJlagZRwO1ZpSSgIsFsTQz8eZNiou0wQqV4IEscDQs767ZW19gRAb33EkeYFGPqlIQesYfGFH9m5BB1KOF5hgKC3OuyHRBRMex7Oc8IJyDWGw0rHVVJ5VTxkicnJiPYR2n9D9mCOUUwiAaGSZnW1THZ82bjhnk2HheVOWY/s8QyvJq3/WKOlr5+cSgRkeUqkUDXgeUsO7f+7Yg4eWNxO1mP0Wvm9cVx+4B8BfHIWs9iceSRZ1D5VXR1RjnEuLVBre7K6aktwH0f6r8OGdzggLqIjKmFZVs1ygnYgeLrsVfmASMefQcTy7sKTLIia4zIK8zK1xm0Y22yU/VdvBJ3RXBSGMf6tvnhDazGYWMQDpQyPBB9rlJXNFcMKG4iaJdZBe3Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 11:38, Michal Hocko wrote:
> On Tue 01-12-26 10:26:03, David Hildenbrand wrote:
>> On 12/1/26 10:12, Michal Hocko wrote:
>>>
>>> Sorry to chime in this late but I just learned about this change
>>> recently. I have to say I am quite surprised that long term pins
>>> failed on their own cmas. Is there any actual usecase to require those
>>> to work out there?
>>>
>>> I have no objections to the patch but I want to learn about why nobody
>>> cared until just now.
>>
>> I previously had reports from people using hugetlb_cma for backing VMs and just
>> wanting to use vfio for device-passthrough.
> 
> OK, so there is an explicit request behind that. So probably good to
> have that mentioned in the changelog so that we have that for future
> reference.

I remember a discussion at LPC about that, where people also raised the demand
for PMD allocations from hugetlb areas [2], which apparently in combination
makes that easier to hit for some workloads.

Yes, we should highlight that in the commit message.

[2] https://lkml.kernel.org/r/cover.1792651104.git.zhengqi.arch@bytedance.com

-- 
Cheers,

David

