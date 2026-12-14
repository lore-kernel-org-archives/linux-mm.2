Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EADD8606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 21:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0V6mueu
Received: by kanga.kvack.org (Postfix)
	id 052816B05B5; Mon, 14 Dec 2026 16:30:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 002F36B05B6; Mon, 14 Dec 2026 16:30:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E348E6B05B7; Mon, 14 Dec 2026 16:30:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AE9A16B05B5
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:30:30 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 304CD160290
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:30:30 +0000 (UTC)
X-FDA: 85543882620.03.95325E6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 70FA840019
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:30:28 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I0V6mueu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797283828;
	b=fE6BFhx06Y+YjmoWXCpJWa9kf/dthQZ0EyrvJ+2KjyTrK1ShxQk96g3S4AtNck1zoPI9yb
	X1SZHSu7DaBJCsZvl9VJU6LA0FqGNunjh8JonjzdUS/bhvdcbDLZL/hQ93TuhdoBZEKuo8
	cwxR4Vot1fEoMfA3MgZvLSY52g5+V+s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797283828;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=m+81tMMPg91QJFsXBewOp0nAZ9jl1cO9QLT8mF+wrHE=;
	b=aiqmUrWANiRdgENCepV1EfGxMFfPwEZER1CpsB6NNsU9jm17Zb2igo7nQ4EkQ/c3TfTfA6
	Hl/cS/2aQpRfZ32F5f0Wmfl+QbApVimWBWqamx87tN1homZtpfJKvJv9TNZjBmTUP6KOX2
	8fUM0mzbC4mkmi/SpSIWEX20yRK1hK0=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I0V6mueu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E78F2605D9;
	Mon, 14 Dec 2026 21:30:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB6E1F01564;
	Mon, 14 Dec 2026 21:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797283827;
	bh=m+81tMMPg91QJFsXBewOp0nAZ9jl1cO9QLT8mF+wrHE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=I0V6mueuJauLBEWRcEX4hQY+N8ypbEmSuQBKEy9qFoUbpd0pfn1GXm5ULHqerkCn6
	 QguoALM42MOu6bD92r7t76bewHSuvnqEAln3RnqKCYvnr4ZwA5OEtsr+odoXuMKPay
	 jsD0Ji5Ld71M1h4CPurX/9a/ve6CYGMqGCW8E1PZ7rXvjJC+lWrUSxm5ZbNpDiDEXJ
	 Ue21XgVeMO7NlK4uehIFkGWF+lX01xaDm4Sx0L8UDjPdNcI/E83zpZBWGMZjRKm02p
	 bB/L/9tpLAmbZCWoYcguvToY0ajosIpZh8N6AyfRiLfr50PjDtApR9Z2hFE9nKDWnk
	 6E1SYHD0z9Qrw==
Message-ID: <975f5984-8257-404f-83fb-df3c72879069@kernel.org>
Date: Mon, 14 Dec 2026 22:30:17 +0100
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
 <632c8f66-d614-4f62-90fd-4563bf48c4fb@kernel.org>
 <93b8f781-b259-4fd2-a1e4-73d5367411d7@kernel.org>
 <20261214160746-mutt-send-email-mst@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261214160746-mutt-send-email-mst@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: brnihp6oax9fzdep5fh8jhq1nr5s8x58
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 70FA840019
X-HE-Tag: 1797283828-838557
X-HE-Meta: U2FsdGVkX192crg3NM/2SQJsmeuTAEMpsvZXoPK8hxHFzqzSbFtd0k6txg+amz+iu1Yd7mz3Sntb3lnbRa4VM3ODH6PmpkF2SEEDU7qkLTHYRQNpFh1Mp9wT112wsR18QOgWGE6Q+xKEzUIdqH+otButtSG2MRtUrzXSHsPhRdkR1NwPaQy/9osSC7LvjFw/ITySDqNbsblVsesOntIvjJuzRrK3rnl1b28RbyYnPlBwyrOLDB+D5hWiZbzbUIQRY1Q69foK29gi5WyS9Sonc21b8dtU8mGmB1astvmWemXZT5asYjs+E7f1kbXMELaPe+Xx9SyW1/uuK9x4tGX6YM5CQ9ZU4OeyIFAnIteQqH/47cn2GYf1dMyYJLj45HQjqWOF1DWzf0r3mgOXdh29rxV4aUscDUzVggToVrJgfMVHQN/PfOP+49dOTJdnd8WVrF+CLQm5/JAAn8wIzO1GqLpZW9Fc5/C0s0pP8SrF+EEmdGEKtqULPtAPxJ8+PoZuzFswo0q82m8x42NCPicR6c1RIDklddX6MWriWuaJV5S6h+ivKejMy7s/gY4ZBChaSnTPTe8jlqN0O2IWBa1PYzYjesIFeJoXnDNkmWs3RuJhWPGSIdWW6zFcYixE+uhP2bjlSlV7V1jPUpvjNBYRhKxfzHl8+7J9aRhVWqKXnc5c0S8IGdr+WuJzGrc32g8mlz1mSR1Y2WI5cZLwQSKuIdjR95VfOnHTQ6wiyQQz5LvGDueGXuzd8XrtKMx6Rg9xy64OLmpOMTj8bhyJqw+3yfyYmL730LcYQ8l+q0eDzZK6r8WoPNyuuurtPCp9TvsdClS2PfmOANoU7G5J9/KW3qLuEBerH718lSR3LeJ1FSaFoP1ZeyUn2PykVUYju3zvqt4ICiudGeyTsm0qLSAC4ezwq4v5jMkb0/L8avkVIllk1/b7M3AU240T0/3s/2WFI7vlmo1BDFOmXsW+SUD
 vVUpwBBn
 3SsiJscTdnHrZM5yTd48zh5CVH7GjCFxHOjpkpLb/EMt3dxhaliOPfKzC5aGrgD8LnkduzVae0FGTJ1g5uNLRWeTrOGf0TXigim7+I5MxiOk3HRXoby2qeFqA9TANEJvMXskqFh7kvDyD0g4BeC9pR9m3KO8m1A9zv4PUyGaQYrieMghfRHG6KSvfUOcodTPbTIh+xX7oEhk/oK0MjK3kkDq3jYe7yS1VVrPI3g9x0vtZFOJU/OgUgU8UlCIHeTwU5bd/rss6iJ7SxSTdYKe59XK7OGJDnyV2qwh+9v7wwZRawqLLrKIEP7VEqhuq4hvov+vc38fsJq4OBHqfYmieWp9szX1V/hmIymdsYobH1mOMZ+dtZJvWNqscGlFcBL7PJ1wm+FQE7zMzWkoWzJfH4QXKc5lBm/qtGyPMMHmbNWrppczFaYZRKU0f5+joD/ZyQ5wPN2CAue5uY5r6hPLVp78NrNmo9cmvkepDrSVgydYX8LvsWJYPAIuRsoSCxVs55f25gG07pagJznHgslmA/CsTQrf30HsAX53ckxrZjQfrs/b7Xr6OiEmVPAxLG6zSYSSh9IHeMbZQNILVYQuZVaG+kLAf+Mo57XBK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 22:21, Michael S. Tsirkin wrote:
> On Mon, Dec 14, 2026 at 08:55:27PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/14/26 20:39, David Hildenbrand (Arm) wrote:
>>>
>>> Let's fix it when somebody reports this as a real problem.
>>>
>>> NAK
>>
>> And just to clarify: primarily because I hate this fix and I don't have the
>> capacity to think of something that would be clean. It's just not worth it.
>>
>> PageReported is stuff for the page allocator to handle, not some random other
>> subsystems hacking around in page allocator metadata.
> 
> Oh I see. You think this can't be reproduced actually.
> Let's see if I can reproduce the issue.

I am sure it can. It's just that *nobody cares*.

An AI found it. Nobody cares.

We have more important work to do than this.

-- 
Cheers,

David

