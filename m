Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B2FA606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0PtjuYN
Received: by kanga.kvack.org (Postfix)
	id DB11B6B05B4; Sun,  6 Dec 2026 10:07:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D61AC6B05B5; Sun,  6 Dec 2026 10:07:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C50366B05B6; Sun,  6 Dec 2026 10:07:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8FA016B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:07:26 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EDC304080F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:07:25 +0000 (UTC)
X-FDA: 85513886850.05.63B0F4F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 348B04000B
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:07:24 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e0PtjuYN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796569644;
	b=KbMJQLUfTl+RXWMgkZAQFos0BSnnA921TiapIP+CvHgsO5CL9TAM0rS9VNyNJOGDpovYxa
	fpkwry7pJQzfAWka6Di+ybvjjmNN9thsAV6MRs5KegvNdgaloUwja+TJXTXAvx6lS3KN6e
	VB9eFj5dDldwc0VrP+SsWuGW151F7is=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796569644;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ioTUW/LOYjJGCJTEMn6z7aPoZ9ESpyETrzgPDqPrpYQ=;
	b=TNj3tu0Y14n8NhowFWaF6xDGn1qIt9mvIChbkt0mewxIxenTVROmHwemhEoYfOeqxhJTYl
	QofyzUnooVgSqEGIt7OY8Ar+7dk2UDXBSf1ed9TnyhIRVE5OLj7K3VM4MYsrWSqIvBH332
	oojBgIthHXcfvF04XMhwyJoiPom1a5Q=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=e0PtjuYN;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA86F609DC;
	Sun,  6 Dec 2026 15:07:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580111F0093B;
	Sun,  6 Dec 2026 15:07:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569643;
	bh=ioTUW/LOYjJGCJTEMn6z7aPoZ9ESpyETrzgPDqPrpYQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=e0PtjuYNzPZSQ4vMb3NDewD7S/eHdhD+VHl3P/Hrfzn9Dk6UhhWtCKtTpHJ1BZ/9O
	 vKkxiqratyw0cutm9MrETvkLR7x8kNUi1EXHYScsrXM+OlHfhLT+r+KA7uMgGiI+zm
	 QFsjRrXCKOVpbYwpgMABGzRAxrYizc1nsc92nf2irXDoKZ/CIq/rNrWqqzIYZhiGZr
	 EhZrdBWJ/EYWttQLdNWp02VK2g07WApLvpaUuuXwordhXVYEED+21IJS50shZtUC91
	 ZmLgLlZfdhVE4hH34Oxd2PpNiGEf2qzLwoFVCItHATXqZJl14X/1JzzViQX6vJwy11
	 z6/NvBSp4M88A==
Message-ID: <64652885-d73c-4e9f-b0d9-fbe0399f9d51@kernel.org>
Date: Sun, 6 Dec 2026 16:07:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] mm/migrate_device: consolidate compound folio handling
To: Elkin Cruz <elkin@google.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>,
 linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com,
 Hui Su <sh_def@163.com>, rppt@kernel.org, vbabka@kernel.org,
 Balbir Singh <balbirs@nvidia.com>, Rakie Kim <rakie.kim@sk.com>
References: <20261204192912.513546-1-elkin@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261204192912.513546-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: nf6yo1wgfgjryhd8qdxhamx97tijzgjp
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 348B04000B
X-HE-Tag: 1796569644-209228
X-HE-Meta: U2FsdGVkX1+AljmVwbtjSPYRVqEor9SjfKwaMNdJe+kwm/7zAdELb+k+HUrOJs4kK6We+72lt1sN9d/k3CxCk8Ok447QyjEg7FNMgXVMmbtIPapryfJPMUEcYoZjljqltjFNJzX+Rv6SmP5W5OZ+aH2vuOUKksVZqER24w+1k2wKEW4xDUoFWZCrtL+fWUFUpa2aeOxIGrIiaMV1XTGCGvQKbLEmwiPABDyHxaso5W5Z1XbjZyNm8VeWQfF/cr3v6ZPsk2ZMnR0RZ0m68btPvCir5tism84gpwuHCy8NTktHO2zsDvTtyisRBQeJnvsBjHgYDuf5CC0sEdSKTc9XtWcZtS8tXEIFAuQhJ8mCrLD8FBefGcbHqlj7/t9lfqlNfEXFRk2+opeP9WDR23rN7NUm7K+PDer3dLSn4SZqqhiFs5VXRXWY1tdiiS+bt0TKj0Osc4b/U3N03RokwE3sf6dEDjyly55BGZMfFa1HwZqXyuXMi4ulfOY+Fc6+OOO59nseIrjs06zjrFWdvolKCg+Pb9oTHYAzwTux+Dr9gBzQ5AOlZd/HJ+uMdi7yPZwEYL0B1H0usyMmn8sawvCuUOGOO4F+BIXkIvqjS/MUiYxoSzjQdeaH7iSGYLL1d3CyUDsGKF1lk58qx/ZIV02PRt/GDCpNP6/z6GqpkNlWuZOyWjNSyKremrJknJaxsVW4+bgMhAhydxY/unSsBIdrL3/5GwGOWvn7rk/wayzdmpJyNuxbJ37Qytfw+XxdeJJSj2KNa5T+H8hdhaW6ke0MHBHNwb1OJ3EiKJ0F1ROHdkl2JdcDwwZoSKnTZ9Su3AY0sGzgC3MI8zAPfng95CaP7+i6lgemwDV6SiYkPKZxpLsmD782uyGucUHXSEOQf8bwOohNCoKc2qesCljqUCMY0qVGSEhBhPvkM9n3Rk5dlbClYS8B/tNq8TCxkUwzZEHzYeYLyyyiEbudGD/nEtg
 LRATQ9KR
 TVg5iiL81QVGHZ07GIObTHovUOT9ev2j67di72RmCiPQ8T25gKUKu6E7bQ/wSueZKT03Z+IZ9CZKjskZVF8D0todmDTxaYW+O6wONfIjZdhZyJORiGVCOIVnS84Xx0hCdkQ53oCvoQMD6N4lCVko2wAQS3hBp5i6qyhTs4louCpeLo1/G1A7am3v4CjRIr2K3ErK2LBmxxDLDVAz9WXtnWUazvr/+vZwlx5f4RFKLit/L32IZ3DLIcnSSP2zHiT0Nszfeu5dYkkBp/lI1Op1y/83mrjo6UAZ0mEEDw8UdJGtfJUajs1s5DebwKkjz4Wf72reQTWN8B7N8yKOkV2opnzrhdehaQxjeS30pssLK1je2PYI8828MwpkZ5zbSToiDSV227FBmuecZs8f8voOKsLS4M5AVwDeMk7XTvsi8nxNxMTf3GTxUzln5+YXq6nyAPq/ZrjV2MuuxFNM9ZxejjGrG/V4A3MpRFKpBZN72ICsX7Sl0grGY1Y12lQ6H5NXoSn29dT9bRUzNLXJHfVpxRKPPm96sRqE+fRdWLmn/q2F/nrtgysWDxGqLjjJ3OG/yTuPuM5WogyLt1XAbrO4AyUaWVC7G4ruSIDQKxWUzOms4sSWWCt4MfsvW7kQDZQ1KkPF8cr9H4Os1jl++dqaKu/UfHz6mZOh7Mcu4jSJ00LsW0JQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 20:29, Elkin Cruz wrote:
> From: Hui Su <sh_def@163.com>
> 
> Commit dc41e961a269 ("mm/migrate_device: avoid out-of-bounds writes for
> compound folios") added handling for compound folios that do not fit in
> the remaining PFN array.
> 
> migrate_device_range() and migrate_device_pfns() duplicate the logic for
> locking device PFNs, encoding compound folios, and handling this boundary
> condition.
> 
> A compound folio cannot be represented partially for migration. Use
> WARN_ON_ONCE() when one does not fit in the remaining PFN array, while
> retaining the defensive handling: release the current folio's lock and
> reference, clear the remaining entries, and stop collecting.
> 
> Move the shared collection and encoding logic into a helper so both
> interfaces handle compound folios consistently. Keep the reference,
> lock, size lookup, and PFN encoding together so cleanup acts on the folio
> whose reference and lock were acquired. Also use memset() for compound
> folio tail entries instead of open-coding the clearing loop.
> 
> If a PFN cannot be referenced or its folio cannot be locked, leave that
> source entry clear and continue at page granularity. Compound tail pages
> have a zero page->_refcount, so folio_get_nontail_page() cannot acquire
> them. They are therefore skipped one slot at a time. This preserves
> collection of later allocated pages in a device chunk containing free
> PFNs.
> 
> Document that an encountered compound folio must fit entirely in the
> remaining range or PFN array.
> 
> Link: https://lore.kernel.org/r/c99ca53a-73ef-4a0c-8738-eba1cc89bea2@kernel.org
> Link: https://lore.kernel.org/r/60634ab5-3fcc-42fb-8722-4ba6771acfda@kernel.org
> Suggested-by: David Hildenbrand <david@kernel.org>
> Signed-off-by: Hui Su <sh_def@163.com>
> [elkin@google.com: rebase onto next-20261204 to retain pin_anon_rmap()]

I'll add your

Co-developed-by: Elkin Cruz <elkin@google.com>

here :)

> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>


-- 
Cheers,

David

