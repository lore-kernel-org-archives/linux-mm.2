Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7FD8606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 19:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOmJ/cX7
Received: by kanga.kvack.org (Postfix)
	id B45A76B05BA; Mon, 14 Dec 2026 14:39:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD11E6B05BB; Mon, 14 Dec 2026 14:39:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 970626B05BC; Mon, 14 Dec 2026 14:39:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7339B6B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:39:35 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0927A404D6
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:39:35 +0000 (UTC)
X-FDA: 85543603110.12.131FD83
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 4702E40010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 19:39:33 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AOmJ/cX7";
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797277173;
	b=wJYyYMAgFmnw3DnEA3V5pkZEwLwxLt4C0ncb8N8ZXKqNA7Zlgb+i8Y3P46FyC6I7eDum8r
	gcWMCQdQ0LnDEPXelT4zjTLqfphsOsuBkYdNZC98REidmD5XQF33KLHZUERmCx6JqyxRdZ
	SfMtlZxxBLFb0Es6hrKrnlS3egoWTX8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797277173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MSIFAxYkY6Z4rTnlpt95/TlHCzPxAp5/TfrP9oab7kA=;
	b=HubCypqg5FvXNvR0jyZTi8RHJBDhWLuxO1aqIMR4iZLOrmrelWBdtrYkwtaxKKml1ngYn+
	6bDlYB8hLwNziqC0zXXWbkIeiyCSjo4l6NNpHUhaPc8Y0mCiLdtaRC+iTumop7RLnF5gPf
	TTksbmdWo26k5ucYgWlHSaWvXYCQK7E=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="AOmJ/cX7";
	spf=pass (imf07.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A7371623C1;
	Mon, 14 Dec 2026 19:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F197C1F01569;
	Mon, 14 Dec 2026 19:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277172;
	bh=MSIFAxYkY6Z4rTnlpt95/TlHCzPxAp5/TfrP9oab7kA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=AOmJ/cX7BD18CWsl2dfXj7YcVkrFlVsy4jSceM8Rl9TWJspqSjEV3xPM55D3ablFg
	 rHauU4l/3VXBy4qFlPEqZmrZ1RUgbr19zOJ8SJMhbWjQFbJ7/hQ4FxsbNVLG8up5C1
	 QFMofBbeXWifTycob55DbOGjM976L8ICToRqAn22AziRPDTMKtWqmztTbRUswhHSqQ
	 lNqszbsmiUOZPxpQ1rdKy0MFqRt4go1aju7Q5Fcj1yD/OXOE9UAkvrjSjK9vBbxxYF
	 y500lBlOUwku7N8sW3iLLxFSJ4+M+SbVHm5bw4da/2prz6W8xNI+RdOBTwTr0YVLfo
	 kLh+PTqWfSDXg==
Message-ID: <632c8f66-d614-4f62-90fd-4563bf48c4fb@kernel.org>
Date: Mon, 14 Dec 2026 20:39:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hibernation: clear PG_reported before saving image
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>, linux-mm@kvack.org,
 Andrea Arcangeli <aarcange@redhat.com>,
 Dan Williams <dan.j.williams@intel.com>, Dave Hansen
 <dave.hansen@intel.com>, Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
 Luiz Capitulino <lcapitulino@redhat.com>,
 Matthew Wilcox <willy@infradead.org>, Michal Hocko <mhocko@kernel.org>,
 Nitesh Narayan Lal <nitesh@redhat.com>, Oscar Salvador <osalvador@suse.de>,
 Pankaj Gupta <pagupta@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@suse.cz>,
 Wei Wang <wei.w.wang@intel.com>, Yang Zhang <yang.zhang.wz@gmail.com>,
 wei qi <weiqi4@huawei.com>, Len Brown <lenb@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Mel Gorman <mgorman@techsingularity.net>,
 Andrew Morton <akpm@linux-foundation.org>,
 Alexander Duyck <alexander.h.duyck@linux.intel.com>, linux-pm@vger.kernel.org
References: <ffe1dcb7e4c7975e072295af646c69d08f89090d.1796058103.git.mst@redhat.com>
 <CAJZ5v0jRD-KAFeH_RSneS9+hbm8K5h9koN7v8wbUG7-34f4f2Q@mail.gmail.com>
 <20261130155348-mutt-send-email-mst@kernel.org>
 <7b6ada93-5fc6-41d7-a6d5-afde4b0b550f@kernel.org>
 <20261214062615-mutt-send-email-mst@kernel.org>
 <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
 <20261214125230-mutt-send-email-mst@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214125230-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 4702E40010
X-Rspam-User:
X-Stat-Signature: a5o6hqd5bbgg7b5cghysmc53rq3xwu6q
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797277173-432455
X-HE-Meta: U2FsdGVkX1/CWLMpmNGIwgdu4v+v7srhYFbkfgT4AztixiU9HbN8yaucBWzmnX6pzSTgF9WxC4H497+Mgsq/7wumWuGNaAFKauVSpav7p77Q8AzMUmA3Aj+eCShrgHSYdHmLoBMPwytJvmSLxtfMz9Vc0Q9AQ9nFtMCl/mdA0pEjrwIe+EU8O27LrQmOf5zkZEykADThEG1/bYpl9xo/SHifjc1uQ+kXeRk3Cohwec6JDzw1HPnkZRdZVr52jWlz1nI84aQ9Aidn/VnAlkIzm3N/BnhF2hGQAvjsOWouH3cTysK/Jepwm81PrIyj2MH3onwFWbI8RLH262dg7aXK4Yb18lYdYZb/Pt4d+g8IjTqIEYr3E2rfncUhoQjyo0YKQc9qlocdrsf2Hh1zIyWiH+WtfRAxOuzSOo6en5SD0VMV5r5rk71ZqvMCAdUc7JDI0H856NpHMN+odbGJFI2yVhyCkg9YbhB0ZAYAF6fql4Cb1cIKltMpmgiY1bEVxrbKdysoNSWyAlEKmlfd3C+y2ZYgb8MAa90f5TDGtmlP/IVTUu2qB/mKqz0vC9XNXS0acNd5kbjujc8jznis/rCtc1UtwtQpZoJNFjfp2cl4dv1cB5UZa7RS0CeVlNdl/0gBXwzM/ofthggu/VeLy04gz6DTzhIwMiDprLwr4B9oraaTCHK5LY1Qdz22QpauWqooRcl8Amx5giRM/Jt6aVgp+118YqeDxp4wu1Xm1zRtyBG82jmcjkjdlcn8ItNE6bNuKS3pFgy3jOB/6D8FBlfD8qKmo3Ws6ca0teAQM0XmHOZS5VKONfmo1o/lp0taVhB6GIrUD3MIO9LFjW/DWuZbia6AWB9EmAdLC/z0w7YpstiU54yr74At4jThsMuJE7hV9IhHkmQtFlmIaHKvBBLXdiAY7SxtSs9/n/+tIFBZFKgjYlpsu4/fjDK57kApAHCNPpuSSYYTGS0bGFlBJcm
 JB5A8aqY
 FZb29dqvKj9y0XFbxz2g4ngs62qbN8/WGEftAHpvjzRwT4ciFPss8w65rbyYkj1IzvaHgn/CxlMz1tGSdvL8notexfggNRAaTfQ99xxj4hlEIsTg5CevpXe9diO5M+lKkZIX3xfTqtmHsztkgY0kBkghx+ir+3Fs29U4DgAguL8zhb0QbTb7rvvCgNDur1rJuD0AW/sivLyix7LLwgZaSBPOv7My2PnwzswmCVbHsEG44DVhtGH+n81UJbyil2H2dRHTo0pPDZQQZ58iXE9Dmv9a5QJoTKglIu0QAU7NmWvWFwq9If+lRS+Xoq9ftzMuzGT81qSm7TByiS+QlgENtI5oo91fLDiITBGrczNacfUq/GuHc9IvceEv7XI3ZudkOYpJAyeXL18DNfLGguHSPX24yl9RIqPtjtwlPIpCHAgVbwVPDpCvOnTl7Jmc3hEqqJ72O1Z1MFGakUO4LGNeaOyfJq+tA2OG+4YrraDLyiachFFmGn4+ktMNVfwdZif8LaY9/MaXfBaMkpLIpEmOKX4FlqtKMX2t82LmpZ3GTBMdu6JRMYhbTt5Wxn5Ko0QKLekr2a1mLZGqD9GD6K1NOXMKWe9H14G3ouMZK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 18:53, Michael S. Tsirkin wrote:
> On Mon, Dec 14, 2026 at 03:10:16PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/14/26 12:27, Michael S. Tsirkin wrote:
>>>
>>> Inspection, from some code review. I think it's from sashiko, actually,
>>> though I don't remember.
>>
>> Okay, then there is no need to mess with this for now.
>>
>> -- 
>> Cheers,
>>
>> David
> 
> 
> Sorry what does for now mean? Users are unlikely to
> discover the bug root cause, things are just a bit
> slower for them. I'm not saying we need to
> merge this urgently before the merge window, but I'd like
> to see the fix in next.

Let's fix it when somebody reports this as a real problem.

NAK

-- 
Cheers,

David

