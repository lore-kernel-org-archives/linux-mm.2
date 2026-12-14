Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14813606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 14:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACWdfMiB
Received: by kanga.kvack.org (Postfix)
	id A5A636B05C8; Mon, 14 Dec 2026 09:10:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A32086B05CB; Mon, 14 Dec 2026 09:10:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 948386B05CC; Mon, 14 Dec 2026 09:10:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 238C96B05C8
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 09:10:30 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id A6B2C160371
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:10:29 +0000 (UTC)
X-FDA: 85542773778.10.CEF3B0F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id D82C0A000C
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 14:10:27 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ACWdfMiB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797257428;
	b=ZdPi+5IkhA3W00D9IrHOOT/eysLutqU9IUSMSImNT18RGPRPzm+YFMhwo43Utq9cyXRQRJ
	wLVnN7F9jT6IAKUQXiCAGCaxGvH/ITvjlJ5ynZIIFJjVFVhxVZ1B5vxGYPomSY/9GWqcpc
	09sgcH9Vfc3snShcTdg2HoSYNDRU/Cg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797257428;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5RaZ4aTSN5OW2yWFGS352P1DvFF1ANw3qPRz9QEgFBY=;
	b=w+uBy3VQSjFlxbDXLk8MYAD4ubfi7EKWLp2m/5ApqR1GL2tOa8yCWAnUbWwMr8rHFKZQdU
	d1F5YQ5qEJlJ8z+CnK5x2UCWAiFlizGO5qqeGShXz775f3ffBgFkYaksCuciUNqh/gDSIM
	/GNUqw6txavVmsB/L6rzdbejtCUY6FQ=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ACWdfMiB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21DB66204D;
	Mon, 14 Dec 2026 14:10:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37F931F00936;
	Mon, 14 Dec 2026 14:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797257426;
	bh=5RaZ4aTSN5OW2yWFGS352P1DvFF1ANw3qPRz9QEgFBY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ACWdfMiB4WICDGnN6FoTJa86rKigdmal35On7FCu983RrzUuYe1velpGW3Qagyo4n
	 ADmrH8egspeynYTbdJnToNgbX3vMQWkT3pqG0tSOcm4jOlmlVpe3nK+mfMVVwL2Vdj
	 pqOvllnIUcPAlqf1oGiUxZFVEph2k40rib02S6c8hXOY/c5z1x4LjzfZ4mtC1X6ASq
	 hF4mTjAR0u75Xm06fJ13V6uCQHqG59BdvFHvuOreSTFTdBQTiglw24Sfr/SoY3mXEW
	 Pho+gTw8koZlmbXSFvY5Zx4fl+mtT+RczabrRAU7GfziQa7jjn0SV93hx+CsOUjwFY
	 oexJnQQiZO9Pg==
Message-ID: <edd4b732-9aef-4342-a2d7-53b76a7ec716@kernel.org>
Date: Mon, 14 Dec 2026 15:10:16 +0100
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
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214062615-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: or1kc3xwr7gurs7j5qqsz7ffhf1gwnnz
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D82C0A000C
X-HE-Tag: 1797257427-851910
X-HE-Meta: U2FsdGVkX1/e9rO93xHyCVfqYfPLgKeSjLE4MzmmVgQXM4NlxTJYc8ajKYLscUc1MvJKNVY3Y5irFJ5OlkzfS0mZb4Jy4srgDuuFn/I3j1exGLIlDOGPxd0f56+mY8UW4a+UUS1LM6BZlSFMhymW+rimMukAQhu/JhjAVvAYnqBj7U4XexUV3cuXBbi92G2LHCPWa4qF09dKsJAu2fg+GYw6Q73jlvNl5JPffg89yb7U58nVExUkivkiVwmJqq+HpkyUTgI7Bu9yHeGht2FGv5oL93vFOnCREVPw8d1khFU/He2ns4yviPU1n4WFqcEg73oOP/sK57v2+7l6sFvvUQb2xgzunNs45FvPCCTizyQ7XwyDhXSor8oEdWGwrV7noQGmOaXA7JEejU2JH+b/nlzSjEyYKnXnVVnTCqRNxg23VaYsGQw2FWRuUWc6r5QBEvQVlkGPbWIpYlYO17xJwBHn4TlMqmw0EL7pPTDgOkH65K0gMU2fMNxn8+IR5t/DcUEjD8ZrTG/T0aWJganyQIp7mO9o8XonTCkwXFCii4bkECSPAnyWZvVKn8p6F3Z4X9tr1KXTz7pgOMHijqiOLHTadQeVfkZ4aUpkTD3oQsP9etXYdvNQ8CFuRpSwAY/fBs9Fhr0jG5u/EKOo+jsXMNjJ44xgmXRLMHXDrMxszK7zjql+noCP1AYa6x2gYQ+H8o+1sP6MZCR6Uf+B8F731PitEKYw134khjDWtxm6k6wBYWwH/RYbmyRtGRK6FlcWYoH4mQF0n00pTf3rCpFkqYpjbbMnpjQzim1mHTZYlz66AEh4x0m6lD9otPHPg+/XTFvysiZYI2DT9BtQK7/lKQc/Ps+njzpx41kavr0reXuQtcCFJ6ShMS+U1o+7LZ4uxrebyZWjJ1z4tqyWy2ogsRtPm3W+dl1gKuG3pwyceVvABYjYAY1sx6s109iHaWgymNHgyDHBakmoLJfE21I
 UKEJtbsy
 ZBKrQkkcvEzjrFZK9b+x5QLqyr8CcW8A+mY+sPEsOq3BjKyVdq6sKPM7wGuFIvktietTmSW/tbywBaqtreu0C7BKwMUzOwqVj5yo2V46pZBslfOkCGxNmkBKr2W8PySgvIHHnhqBf8pNbIg0/gaF8r+643ucPN4W58+UKkMN9X+y2MAgssvXcSZmPCIqWx/RfnU8olAD11KrlmviRTyEBRsZNTftXuhuXPaAAqD+5M3xBlrSDujvOawaZThncPfzHg1VGtnUwXqSFj+wwZevy77AFFSP0lWEYidp3vzVWuwWx5wNmtX8Oo5FIvzmeXVE14ggIz7vUC9a8fwAMVv5ZsyhKOiXcfQgOYroLPs7QNA05KCYV2LZ4T6qVkggrvm6OvHaeQ9BsObd4u+17K5HYpC+Oyo2vqQ2yzKWQy2y5t2Oww6Yl1PQhOjJxvhgbkfxh/yGifzSvz+OwT5HmswsXLqfJCXkg3FMzE7r1gDuklb5uXnSCH/1PNWim83Jwth1CzMsuSdJjJjIAmq5fPcnCLjPBneE9NnQmAryLSCLUIs5AoxcBKuMvRcu+T21cMt3Yo4q45GQtmLaCPSKKcvIEWm7mIsMN+7adplPG
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 12:27, Michael S. Tsirkin wrote:
> On Tue, Dec 01, 2026 at 10:37:10AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/30/26 21:54, Michael S. Tsirkin wrote:
>>>
>>> Well there's presumably a point to reporting right?  Specifically, I'm
>>> using it to free up host memory.  Currently, the host will not free this
>>> memory, and it could.
>>
>> Hibernation in VMs is uncommon. Was this found by AI/code inspection or did
>> someone run into an actual problem with this?
> 
> Inspection, from some code review. I think it's from sashiko, actually,
> though I don't remember.

Okay, then there is no need to mess with this for now.

-- 
Cheers,

David

