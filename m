Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D13F7606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWuoGY6T
Received: by kanga.kvack.org (Postfix)
	id 90EC06B05B1; Sun,  6 Dec 2026 10:00:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8985E6B05B2; Sun,  6 Dec 2026 10:00:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 738C06B05B3; Sun,  6 Dec 2026 10:00:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E5B186B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:00:46 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 710D21A074A
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:00:46 +0000 (UTC)
X-FDA: 85513870092.22.556F55D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id A4B7E1C0010
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:00:44 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XWuoGY6T;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796569244;
	b=G3ooBdSovf4UCo1mQK03csb+djPzunxeyqFpGqDGAMs0gzv26lyXdfnbWbMrS2t2UUwe/w
	yt7Fov1yASLp2BsiUqKSGDaF/ZDUUOMPBcxiZ52JoQkJ+zUZ6x4KpaZcyN+Z+IpomIKipB
	h9LjhdSlnZzc4iZBBsJv9h3hNa/4N74=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796569244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=erZ0lUQ39fX1qGwIzLzTs5Ar82GtqCgzBZXask/on9o=;
	b=JlaLcCJiiSLqTbUe16oyjT1wRHGuOjcs5N6OxQ8jxdKu/TlpICnC2+dU8pKabzvF10eeH5
	QZkFvlKYnBaHjRUE/kJAVg2SrimecmulbXnmtDntY/BKIfP76oJRkSKq7esGzBQQt2Bypc
	nTI3dtqw0MRKMswbDeelTMWH7LS3EQ4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XWuoGY6T;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5704C60F75;
	Sun,  6 Dec 2026 15:00:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20781F0092B;
	Sun,  6 Dec 2026 15:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569243;
	bh=erZ0lUQ39fX1qGwIzLzTs5Ar82GtqCgzBZXask/on9o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=XWuoGY6TcxdQ/xJKPKSdWeIReIY+u02htS6DlM8Yd2UWrFUUciS8GCmqbqVvneHy5
	 xGjEqw2+si2OXJkfbdBMjkZcsVGRCHjIHh6cDGbIf9+K3hSCmi+oSusdHC7ucbo7F+
	 /Du+DfxYg5a/kXrQdmXCgvnVeCUaUwovtF5m4wUBFjQXAPdh+mHTbcFyoRAmM7QAUM
	 Gdoyc66BFefcrCfiolg47wXub0hG1sl+Dn9+hT5XHOcNqFJzRzmUpOAwlHjOF0jmSK
	 O12+TUWoizHuXUKMgc/83KBMczHlPlNIvG9TVy5y25Y44Wh/pRpt07FInpN4s9wkT4
	 9ZLwM6QrjVLyg==
Message-ID: <3f47c999-f6cc-47a0-8898-1f72726daa76@kernel.org>
Date: Sun, 6 Dec 2026 16:00:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm/ksm: prevent zero-page remapping during
 ksmd-triggered THP splits
To: Nico Pache <nico.pache@linux.dev>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Cc: Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Kiryl Shutsemau <kas@kernel.org>, Yu Zhao <yuzhao@google.com>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Usama Arif <usamaarif642@gmail.com>, aarcange@redhat.com
References: <20261204-b4-ksm_fixv2-v4-1-c5053d804e00@linux.dev>
 <d5e378be-f8b2-4b0a-91a9-23e1ab78b8f7@kernel.org>
 <02b38719-02fb-4783-949b-2de8427f551c@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <02b38719-02fb-4783-949b-2de8427f551c@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: A4B7E1C0010
X-Rspam-User:
X-Stat-Signature: hruy8ke37tgeikmpzed54g997no6egrc
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796569244-984140
X-HE-Meta: U2FsdGVkX1/vVc+2FOjRIie1a+xF5pbRpQhc0dlgBT3S1A3HeT1hCrGapYxHbqQQi4RSs2jatoxBKUehM/U18lx9xZ+aidIw0O/yZIZV0W0GLvyATUae/+ZxQlG9gDLb1efDew9sLgAikLu6db9qFnR9hEhLRPPu6KDw8q9/wXaA78u1SexUb9abebX4JXwPOivBy6tf+BvGbYEaU5RLmkn9KsGP0oAHNXzaoF5EeQ7pF+DcRzVJ383i/sk34hONmrn3uX0KWc1FMs8W7TiuBLb9eTj3ejcy0QRA4ivGYFpoq6U5RAbGXaFPu6UoUXL2S+O4ISXTq3pXWb37znlyN5bMekfmyDCYSdyGh/md9q8+VnTiOpMm7OR18+VUjrdDxToEeLQbUyweo5glsr1bAozefGeEoTAstazNYnwd6NT0DK3V8CrZzSVqUSWRSANhVfqnd/2vd5qR45yi85C+EM5QM6sbXZUVVXV2n8/y8NJoqPw8UYmvsRG6p8r1k9O9tcp4RHjld19R66NrnnNWSI9gUqauECFCDXhkCE6z1InUIm0+Ku05Kg0KdZAraNhYVeAMuWNpZxRVecEHvW4+jV00vawJ92yfjV86q6mLYHGVE5Ov9RUK7jFPt4F8J68v/tmyemFkTndRWSEiZW4R81AYZshD7KZ4vHF7z03e9CEnwIRJfghW9ORvTQw2xvEYeBBPZ7mJFZUaVK41XqvDKe4s1Ncu6y81ItzyVEAcizIfZmDXCFQn0Ic4srnaKoimx/5m+Dl4miDpbxkXlLyo2gr6xGCA+IAV4Phg+5aWjBP9xkBjby4aLhhVskse5zX46fqifUOrBuIO/Xs3sGvUo9tTAvo4nAiulIIfd7sLrqEbIwme2tgLx6ZmSXdIs8G7Nnn+xhSUf0h3x8OhALNI+FHk9B1y4Bt7WJJI0FHECTars8d50DNHr0QXlf21liOa+5pZ+mO/j53d356h69e
 NUV/gN6q
 k9sTILIVeOyrLA9cXZ0MFCP0CWIedbuD+CjfGcyeNLSyWXsPYAvAWUciXLYR4sJidNwKSmL9GkQXGSuMg4f6OM06oO+HC0YlStamZmibPEzc9XJeXdFz4XkRD7Na043GJdzIfnhYAFZzfTOw54oZFAsUvHHWRQHw7gAu1wZ/Bi95dGUwv8+nhLv1frI/yPTaB7LcvIjgLkWXgFkzCCv6pELYBN7NyDW0g2R1oCU9JEQv2Obvswh648hz5UbT7fgH9rHaA5uM+PZ3HwdpjsXBuNOgb4KphIZQRyKT9QiLt5Mm+X7OSrb61bQXPnY2cu8BuZkNNAdeLKEoXMTDWZda0phRsQJV2IGT2A9rBwWBUEq6Cxp07jiv01MH1IZEscI1ApOC4x81rUoWNXRroqs/1BHd5dciW7T8z/vfkkXgfnPVv71vk5zJcgvGgcc/MdXNZeFZb+wj3nmtgp5NAdOkd4ZXA5hjMn+K/GavXPUBJDY2Ufs/QcQZB8kqjQfTyX8QonzzMKvuVN+/fmP0WTMFm//3QAl2YK0WKmQvJBdDBa1hxfufFdloBgBxrKPF75woOlN2L5k1c18D1KpY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 21:17, Nico Pache wrote:
> 
> 
> On 12/5/26 10:46 AM, David Hildenbrand (Arm) wrote:
>>
>> I think I'll reverse both checks when applying.
> 
> Oh yeah sorry you did state that in the V3. I also forgot to pick up Xu 
> Xin's Ack.
> 

Added it, thanks.

-- 
Cheers,

David

