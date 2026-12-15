Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4EDB0606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 21:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osBVqlhD
Received: by kanga.kvack.org (Postfix)
	id 57D3F6B05B2; Tue, 15 Dec 2026 16:12:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 52D876B05B3; Tue, 15 Dec 2026 16:12:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F53E6B05B6; Tue, 15 Dec 2026 16:12:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 115A86B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:12:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 94902A81F0
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:12:20 +0000 (UTC)
X-FDA: 85547465640.22.D3CB592
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf16.hostedemail.com (Postfix) with ESMTP id CB843180004
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 21:12:18 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=osBVqlhD;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797369138;
	b=l4wWGG6GwDyn+/Q73DhHPltBboISEijzaRasz/0KdOu9VYiqKrS+A5RUqqLszhYE4cxqHA
	U4haTWvj0tiLOm+G8nxm6elsvGKXSxYgdH3bY1LokKw3Mv6QjIzg1lVWmySIyVXHl3OOcC
	NFvSd2K/zXIJyo0Wu3iefQnzchNBTpw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797369138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dDN3ZM4KhzEIJx/VolGU6MZeMAkL3t9ND+xhukW2oz8=;
	b=55IOPRGVsSo2dVEWvTp29/pdEpaRBYDmyWFM/jgN8W4PeLoXTcahYucVWfGpjmfmaYN5vD
	c6MXO9sz2rpcxo4oqhEOuizSIiC+WsmXIOzigEZcJhfhSTTfFZbJ98b+6YkE8udk0nemZS
	eyYtFyOXe1y9JxkJsHCg+2hjFkp7zPg=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=osBVqlhD;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4B5CA60F1A;
	Tue, 15 Dec 2026 21:12:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B37C1F00936;
	Tue, 15 Dec 2026 21:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797369138;
	bh=dDN3ZM4KhzEIJx/VolGU6MZeMAkL3t9ND+xhukW2oz8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=osBVqlhD3IMTkTu3HzmR+SmJ/22KVBifjBtw+bj7FoGCpH90rUq9kK2h2rGs9zPWU
	 67unlw5WBDd7jZyZpv81oaslUUpd1ddYYOhXXZoCCwED3nmEHYgFjX0yizyxtQeL4P
	 SU/U+U68ooJui81hp5kRcPXaa+dWzOXQW4uEQ+pg9cREGA6Xvnpo+3kcNvhMVeTknB
	 2ONODQc9BXiK+Zmy7Qxc0+ET3q1+Z9FVu9Hsz8NXazir71m/uZD0qBIY3glg8n7by3
	 jy9jbsx0yrYqmTGR5rTjONk5NYBNHHjbcstm11JQ7tYV4EsoJBG+xENSXJaPmxaO/N
	 4siJ9CL9ZNv+Q==
Message-ID: <e0db93c3-9b96-49d0-bd82-f25af90c9066@kernel.org>
Date: Tue, 15 Dec 2026 22:12:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
To: Zi Yan <ziy@nvidia.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
 Chris Mason <mason@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 linux-mm@kvack.org, Kairui Song <kasong@tencent.com>,
 Yeoreum Yun <yeoreum.yun@arm.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-kernel@vger.kernel.org
References: <20261215141331.35341-1-mason@kernel.org>
 <237b298f-c55a-4b28-b4c7-de532875fb77@kernel.org>
 <CAHk-=wi4OpR2ea+EsGz39t74w-MZctBrf_fFDj1pZW1yBskBOA@mail.gmail.com>
 <b2fe6f74-266d-42b6-9b9a-4b67a174d8ec@kernel.org>
 <DA1A5DD9-00D8-4A7B-A6FF-928E77E12B0D@nvidia.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <DA1A5DD9-00D8-4A7B-A6FF-928E77E12B0D@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 8k659ompshky59atxfxdrpmck8ob6rmh
X-Rspam-User:
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: CB843180004
X-Rspamd-Server: rspam01
X-HE-Tag: 1797369138-666420
X-HE-Meta: U2FsdGVkX1/gvWBxHEn+5fAKd5i3fmyQqxyH/yTErPkUjWDZEkt7tjOw8AtIp3QA0Ue12jQU8bp51Sthv6WJ+d5HbB1Ixynph/NVnRRXKW1itorGGB0goNZq0E08HLXHH4T82ysmgabKFypT/wcGgFdxympGCIdBxwsGBjaVELEY4cTpk8ExctN1n33w/S7hDD1eXZhc7BREFLvEnHvlz/X/Bn6vamy5jTQN71p2lYAAN2K4I3lxryYjhw2iRQXaFqqUTQFcCEZS/++tK1/GTMKSdQkFkbfvkSsuq4CaBc209ZpVrTLYJyPfDk/hXfdgjfL0PF59JFuAKS75aT33qsDNUZNPR5Q34t6J6j65pHlJI+B56mWnaqhz6y2C98xux2T/NAcIeuxPcfK2S3TBnQJ4uo9ydBTXrWVGg6wpUjVmyusjyuq1Ch6MudFXJLk+0k52mIWTiOsQ/9enpXMSuxcS44iJirHPr1U+BZjogWBgXDPqfkH76+fviPGQr8f/8Ekr8el7Ncz/8ai5NG/tWxDBF7Nm4xQ/WTizHrxewbSv1l30LE1e7n3uUSP4Hf7uryIz2ucjZAe2RI/mlV2d2mdEyw1NnSkEoLfrZ9mVhIY/DWW85F80PwiXulRvtP7fQXvSUwQ4F+XEuYKN/uiqL+0D6dgsp7LCZ5kLTDCwKh3atvB1Yyp2TCR1sf8Z9eCDX1foxOqfysbbVgkbu3BYW8PvtWZFG3SElCvmAmesMmn6Pjk72h5lKHs+R7ZlJY0vvicqzj4J6I2kTQUvpUR/MJb4t2rFdBQ3d65vyxV675Ylhyf3y7C5NiC2PxqM8nDnglZXvfvycAIVH9Fnd7dAzcCx5uHzufY8qHhdcbi1Q9cXvN7Y/pVtYoSWbksBbrPg/4sHeUJ39wcvHZkQu/szt74xWTwVHzDRNpKDuv048fanYLutWTVB0oKYR1l2Z+QRfw+GG/dmsBLbVCDcgkp
 cmqEYL2p
 CJJdJDo72+aUijKkhjSytVnbonv48esXLaccwSh+tGkwyaV/gO4Ro+GIrCfDNC+0jqOkdFA4UEzPwjyedWAx9B6lMRwAutCmu3MiA++/9MhfY4eeJeA653FxceMuyYfs+i1l5NrFfK7W3EBe+tcpYOEwTuuA7rORmWq6ELUPnVxOAo+cC6zdTpaeUC2G8Oh54pZbHilGXd1K3VI4VlSnDnZ0nCYUi4ZCKhm05oTdpYpf8OS6BeqEmi/h/E8T0c3jTyaT65P9+2DGoDcfcwFCUldkXqYsL52Ba6zOgg8LhEaInqcAuz+uv399tok8ut+uBllQEWdXBAzkW6QOgK8ZK2mAW1G1XY3FCvEdFcGM2CGim9heailhLGdNHtVK4OOfZlFPA26XMG3HiVvsIfFi0+BIeDmxxIqrFdou+g8wZL9uSnMuaHKvJSxKExunXQrgYCmORnFOZ+/aJIkow1xhtF+K7ygv0WO49kHC2igJ3XcXz6Y+epmohN7j+pONkCiv3E93buiUV3a9QYUNnjXGCEWoUK+ISzazNtyvzaVdHsVI0ik9Z8gqyitjQSlMqMrJGhhLza4CyWdsV9+k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 22:06, Zi Yan wrote:
> On 15 Dec 2026, at 15:34, David Hildenbrand (Arm) wrote:
> 
>> On 12/15/26 21:16, Linus Torvalds wrote:
>>>
>>> Well, if the oops is reproducible, and there's a simple patch with a
>>> fix, the answer seems obvious: apply the fix.
>>
>> Not that one, too shaky.
>>
>> We have two other alternatives in the meantime.
>>
>> I tend to prefer my simpler fix (don't split something that is getting freed
>> already, doesn't make any sense to split in that case):
>>
>> https://lore.kernel.org/r/77eecaa6-1a67-4f0f-a738-3566164415cd@kernel.org
>>
>> Seems to restore the 7.3 behavior,
> 
> 
> Right. The only caveat is that migration code can still leave a weird
> folio with refcount == 1 not on LRU without PG_active/PG_unevictable
> for speculative getters.

That's a different, older issue, no? And the impact is very limited.

I'd much rather fix the oops as simple as possible in 7.4 and then do what you
have below separately on top to handle the older issue.

Or am I missing something?

-- 
Cheers,

David

