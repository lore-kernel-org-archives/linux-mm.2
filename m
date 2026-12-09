Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32B22606A32D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9mqAZHN
Received: by kanga.kvack.org (Postfix)
	id 579B16B05C7; Wed,  9 Dec 2026 04:26:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52A866B05C8; Wed,  9 Dec 2026 04:26:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 418966B05C9; Wed,  9 Dec 2026 04:26:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 153966B05C7
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:26:39 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 156C580351
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:37 +0000 (UTC)
X-FDA: 85523914434.04.620BAC4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf04.hostedemail.com (Postfix) with ESMTP id 55A2D40004
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:26:35 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z9mqAZHN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808395;
	b=ANbSuVAe0y73y8HqURMu4w+9Sqs2vC2rf3USYA8okhNzLWbwfC9ljuLCAmhwjzbCxbWq15
	zyfyrOuTuJ9lLI8V2ZSIMZKU7kfgoXG3pSUu6PRpZDu84RfqTDksfuf9qGeczlkfjm6l+x
	vXrS0JzIsRTPWq1oGe3dTBPbGfGSwNw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808395;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4+DEsyaWuaK0toL6bqd5NemLbiPdyFMX5q5ACxCZCH4=;
	b=1UUJILV0qBaX0tcC46GIrphBT+Umxu86pLa6y1tLF+HTXa+SSf6cViALBbP/ZSC0dk+B00
	wPDgzw2DUVw9xeYwFxt3GzoT1kLEBE8QFXQAbfPSxbLdLqETNBpX5r+/msW4YRRkCm2Z5L
	Mm+qL0kyKvWZkCjxH/GBcKiN0vjlPvc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z9mqAZHN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C7299601B7;
	Wed,  9 Dec 2026 09:26:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD5E51F0092B;
	Wed,  9 Dec 2026 09:26:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808394;
	bh=4+DEsyaWuaK0toL6bqd5NemLbiPdyFMX5q5ACxCZCH4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z9mqAZHN6waPI9s3759JB9m/BOTeY0DOzoBEZV4QdrzQUKBKTH+4rtpzP/V7dT24e
	 E4GjR1lPKTy32HWJb/kA8qs/BsTyJ6ShWtLw0tx21utgwmDGsWUyxrOmBxkk1hTtI+
	 dB7veqOCI5k4UITATAfXp/Wq7VdxwaNfDUOgmq0wpBrN4AZr13aPL8qfly/fX0ELIF
	 W7TDxxCj81G78MpXQyGAU1c5QYmTf9JH1U8AwHWw4NiabQdNIqwGE8LsP81W8IeliI
	 HNRtHrYSs3YMEA4OOnW+av1A36Dl6ihFgcs3K+nqZeLfEwsA4EtX8VROaQcEpVjnW1
	 2KdEwSvPiVvfA==
Message-ID: <31faf348-7b3e-4539-b01a-b7acbe51b3d6@kernel.org>
Date: Wed, 9 Dec 2026 10:26:29 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/admin-guide/mm: fix shmem THP policy count
To: Baolin Wang <baolin.wang@linux.alibaba.com>,
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org
References: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
 <fbdc7b8e-f132-431a-b69e-e47114883c2a@kernel.org>
 <68d2faee-30fa-4060-8da6-4ba2a9757a3a@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <68d2faee-30fa-4060-8da6-4ba2a9757a3a@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: nu3kcm1pmmo7un89r1pzfhis5ng88c47
X-Rspamd-Queue-Id: 55A2D40004
X-HE-Tag: 1796808395-981845
X-HE-Meta: U2FsdGVkX1+26V+aQYSO6W3pgJgYiw+cS9YVg6hbcKKon+NsEvbOnGNrM5VDDteV4daslaOvc9RlOYdkDn/kHWhSgwLZgn5zUxLn89gzk9TPTTBxDJLh2CnifdGtETqXMDyOp4MiwEJHiHxyboLWfzyXA5wGUJTJmmyP/0NIU81lVW4CsKNpp46CQgOV4oRt4Fk6IJNfyei3QPC8xdrx8cBHRzzN6nE/valcsUnzgERj+LdtdMJMii9Hkl6xjH6Zue92RneFb39tCZVVHz5xbzneFFN+mvHU8/c8x92mSJ0enNPe5J0QX/ZohmKuN8D8IukDM611LHVeNq2VOUhwkerid1+Lkn1/age5xZhF2ST2fHoGO0bL3A5NMhNSAz1fQaqGLWG0noXG3FbY1xSTntprwDA6/1vjRKjjG1Qe4fW0MK0poRnkKvAL+X9hkN4g3cEFfgMqPK7Owj9uhUC6R/4xmlNXMVHprBe3H3q7U9hNVxHEbqaaFbRWiW1FZgxe9wdfbZUMKXQb9rh3KGIFAiL1UcfpCSTooDO4Izk1vfK054MJPDMY5wm1JfO5SBcxIXOD4H+1byONbfsgEttIO9FJTuX8a5CYpE7qmfnHU3tRxT+kwKxz4dw9EeY7s/3g2KrWSyt6pmK88Lv9W4ZS5ODrcsm2izw82bvu9H9dvUVaM52bxoJydp708uHUG7csT+gFJmi9wgLPQK+iNz8YTv7UJlU+pOiWE+aY/ryjwcmx1pud+UkSk0AMWO+bLxgRX0w8YzSZCdU7uEaUAgcHmeIUluxcdJiyGF8+5/bf0eWYDjuKMSaJbN3Nv6yIUvNdEv+eNO4RumHVasr9N7UgxOvyJh/m5Rf6GNDZRfQPtJSvr7izKSYRTA9m/44LQSsX4bgUj6S0WYcuiGD4xXqtl2GITfPKFnYjb86oIiuRCrQSW59N3A4Y7IRQKHVSCp6cJnoIdXd0AqsSwdpVL28
 2xAKCzh8
 ZES/sqFHeVacMnJua1ETgzHdleUMkXUsb34z7r4yZC2V4k1ZoXVhyXzSG6/7+chtMO6MqRGhzxjvvpuNgtkCCchpEGDj3VFDaj82TaXzEiFgrIbIgFEYp5LBdEJ+pJrxX5UEKQ337N5q+ac13ekPHQl+BgEIlVRc0FOopJThfRtF34uEdmdLKxohGwebx/1lIEhv7KhnJVvdBwyfTy7+j59qoFq1oo51swWY+45IshpSMIyS9xvjhF6mjrsuy04GaedhuKkY04oF17fGdu62aOXGb8iIReKJKkRJ6/87CL8bMpiAdaFMONKFNB5MenC2JHFmDyiomvPqgufvFHe2dN/LGvX+2zofPDnGJ4NGok/UYH/6O5fbif42UFuOtjN3d0BixVPBroqudqlQ1l5rhfHze+XomqPXT9SZv0L4vxJ5kkNsgM8w+2uddVWFHnfLrsPv+i16ULYpd0UJfMHKaGRM+kiudpH254j5Oy5sHYNJaqxcCa+fbqWoeH6Rp51CdS4L59sibLUaMV55CENmxxELC8Aa+C3xg8TU+ahi1jpp9nurGM2G6vPbvmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 10:24, Baolin Wang wrote:
> 
> 
> On 12/9/26 5:13 PM, David Hildenbrand (Arm) wrote:
>> On 12/9/26 08:53, Zhao Zhengzhuo wrote:
>>> The paragraph says there are seven valid policies for
>>> transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
>>> accepts exactly those six (always, within_size, advise, never, deny,
>>> force).  Fix the count.
>>>
>>> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
>>> ---
>>>   Documentation/admin-guide/mm/transhuge.rst | 2 +-
>>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>>
>>> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
>>> index b187d618452f..fd427d44f822 100644
>>> --- a/Documentation/admin-guide/mm/transhuge.rst
>>> +++ b/Documentation/admin-guide/mm/transhuge.rst
>>> @@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
>>>   Similarly to ``transparent_hugepage``, you can control the hugepage
>>>   allocation policy for the internal shmem mount by using the kernel parameter
>>>   ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
>>> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
>>> +six valid policies for shmem (``always``, ``within_size``, ``advise``,
>>>   ``never``, ``deny``, and ``force``).
>>>   
>>>   Similarly to ``transparent_hugepage_shmem``, you can control the default
>>
>>
>> Yeah, why not
>>
>> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>>
>> I'll pick this
> 
> Sorry, please drop this patch. 

The six vs. seven is a correct independent fix, no?

As I discussed with Lorenzo before, we
> agree that the 'deny' and 'force' testing options shouldn't be exposed 
> via the shmem kernel command line.
> 
> I sent a patch previously [1]. If you want this patch, I can resend it 
> with addressing Barry's comments.
Then do that, please. I'll not queue this here for now.

-- 
Cheers,

David

