Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A49E606A32F
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bt6ZI7Zp
Received: by kanga.kvack.org (Postfix)
	id 81BBA6B05B6; Wed,  9 Dec 2026 02:31:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F3D76B05B7; Wed,  9 Dec 2026 02:31:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 709366B05B8; Wed,  9 Dec 2026 02:31:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 033006B05B6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:31:15 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EA47A1A0313
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:31:14 +0000 (UTC)
X-FDA: 85523623668.01.BF0F9F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 5781720005
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:31:13 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bt6ZI7Zp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796801473;
	b=eCSaPzf0y04czlZnh+K3vEeXbrrpqebUOTWGkWmu66xNX1CugaaDUg6qiTv/lPCWdUeEiY
	sbl7dPZyT3RNAKAQ05wkzx/iPGCz/oOl6JQ7PYV2x75IQNq9AbYrrG4HF+mbi2E5y8dc/r
	3L/NC20NP2iWeJsy3KXnk/pKqwFzgAo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796801473;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GMKw6b/aWDTayR8KVHg1ViiS29fnlTvUata7fQn5wGw=;
	b=PgfG/mZwt+P0ZetNbJW+MV06AN6QgHKZCqRgwPmvd1yJrXDwghit+yeFSMdC/bYI5pWHB0
	0VumRzDNFUumoOyrh3LQEV7p4uTBGh4XdEyA1hP2qf4S/mCrrdcR9bvKAD+srwpCHy5Ll6
	M1U7mvaqQwnwJI9ieqWXo2bCwTHVO+c=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bt6ZI7Zp;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of harry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=harry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7B87861F4C;
	Wed,  9 Dec 2026 07:31:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8EC61F0092B;
	Wed,  9 Dec 2026 07:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801472;
	bh=GMKw6b/aWDTayR8KVHg1ViiS29fnlTvUata7fQn5wGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bt6ZI7Zp67CALpONgwyqe+Z7vj+gadqpznD6sh67f2Uj/1048wl/tQ3aZjqAFZpxs
	 QNhS2rH+ngn+WB8Y5h3izlc+KsKaYWa1FBG0jGRpYddwhLsMxzgQyzoIpP2uW8LnW5
	 3adtLzESYQ3ZD5FzFmp8Yfn5ff0hVgxZWQW4v6ew4dkBr5prI8R5NtRaKNDpaoT8a8
	 bkYlARG7r1h3Ryr1KEO6G3oHl5ipW1sA2H/Qtvr83Kwx4YL47yzZqYHyBDsoS1oI0y
	 NhZJoETw7agsUQ+xIlg6rTDjs3NRm0LKOOMo/Ku3yoGSI/F/Qr3+bLhufLe5uvZ4PE
	 Ge35GV8iU8cLQ==
Date: Wed, 9 Dec 2026 07:31:10 +0000
From: Harry Yoo <harry@kernel.org>
To: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Cc: Alexander Lobakin <alobakin@pm.me>, 
	Mel Gorman <mgorman@techsingularity.net>, "David Hildenbrand (Red Hat)" <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Usama Arif <usamaarif642@gmail.com>, Suren Baghdasaryan <surenb@google.com>, 
	Michal Hocko <mhocko@suse.com>, Brendan Jackman <brendan.jackman@linux.dev>, 
	Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 1/4] mm, page_alloc: use ac.highest_zoneidx in bulk alloc
 watermark check
Message-ID: <axkChMifee_HYE1J@thinkstation>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-1-ee7f3bb197d4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-page_alloc-sashiko-fixes-v1-1-ee7f3bb197d4@kernel.org>
X-Stat-Signature: 9ugh58xao9hwggtau1pnoctyn4z7aay7
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5781720005
X-HE-Tag: 1796801473-715807
X-HE-Meta: U2FsdGVkX1/UPM2qa47ALE5n8tIX/ImVzNw/rNqxtJTuxUmAVvKMrlOtvokTKNRTK/Oeu4kX4Mbm9bPCU4sgPJ7ieOTUW+Y7sNCp/zLKZBNb1YYM79gcZaJbLyLpo2HKWfQYvzBVNTr25+cxVXnYnuig/CCl42j8LA379KE1H1axu2DvNa+lG+bp9v7TmxV7txFazzf1E4wftifdweXITyyJIcoVFqyd6G500sFKeBvCkYnpQ1tNTC9CpqsKJ7OPnMiNbqzJkjVCMnheVqZqLKdeEs9MruCThhOnzSiaiwctqjpGQcoRFsZufHgq+4iwx9aONlLfgxPvbtlg97XiXGF0rDdGIM6diiwFXAn36Mc+zbU04L5w9RBxmFVZQAf7PUZygExwFpcO49+loSNeoy1ketkMs8mzHz0F2APC1bkv/yY2oSj+EbRuC5uKOzr30+rzxmWGOPx/7afOMr4PSH8fmDbvNOtesrP8WRcHK4LRbp2Trz2+IsYv1c4C5QfD0NJE6vtHJsQJ0C0qIFCuXJhJO+UsXCJo67tzdHAKp089OwrqQGPpqjHfMRM3ePvLoXvTav8EC+tgEVGfU8jdatgLxKn5Kknr/r9wzsgUap3g34sNhmosmi386+umDQtYjcSW/hSuCKcSSHFYhjS+sqzsBziPv/iUbqf6pPWsZ/Rp/vYCx5R8X9lDlkk6YTEQzlthdj7WpuF5I1eUL8OiOw66juYnWRku6/1ehK976nlQ2SNGc/uJyXLskuBLaCo0wwHH7mSIvxy23xrQVy6nzuCEQwnOra5l0ZfZ9UYTpF8Op0dn3Fz3kSDbEpAislYlIQwJkWDIWJPejQbf0xLnGnLYOk8JZitTSweBSALBC5z84/C94mA7OocXiG0/Yk5nlFZ5cryuJu10dLWw7G3EZMvAfjm1bMBuFzWlKc7wnlVOrHUaEVulksPWPVwjWeDDVjExR9CAJxN7UhLN0+I
 HbO0DqyM
 s6Y8GAhCEphIE3PR/n0dWBsIxYQir+VzGP9ea9KXBLsEJyxppf192KeYUnK2LamItISX5q/Y9YiUvl/d49RpNU137axaGxzKob/aDMXt8Zm4RkgyI8psP4d0FYuUYV1BEDwz/FgmtO4DHZlNCeVIIQA2ZgZYhgj2lnGeLgGXVqqPYgtjsnlYxrfDa/HK2X00JLGfs5Q1gCxljo8z2knnuh6EqG+G+WsspF/GpISNqu8wM99kAeGWG7+aSnXBrJ+i/qUPFGMlqR2Gt1D+Cv13R2N0a2NMUxaIZGML001631uHlar7yrHuqURnG2iMcCzHe7HXBJRpuAcfw+eGmyK8PpUisT0DQF0xqD64GyjppAnpAVh/5W0PfO1bdkTvfp1JXfZe9F3tYyU9IVevxLk10kqtU8+MV09p4Xd/VuOxBYalmsh6uzxBq0Ton3UZ7LXPR6b0y3WPSd/v54zRIQKFLuPXHhLlvPRlh/tCXc3U8Ygh7TmfEmL0NejUs/qvkvKVXalPSmEY6uvyAUK5GiyRvwnEwQOXHY+ZAUfBZ3RqffmrbM3JmEJY/2TFAEmT2kbU6V5Leteixk5bpSLi9MqUGLN9YMYEU0i39lA5Gi5OBN4yetks=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 07:12:01PM +0100, Vlastimil Babka (SUSE) wrote:
> The watermark check in alloc_pages_bulk_noprof() uses preferred zone
> idx, which might be different from the requested zone idx. Sashiko
> claimed this defeats the lowmem_reserve protection. That claim is wrong
> because we don't actually iterate over nodes, and for the node we check
> the preferred and highest idx will yield the same lowmem_reserve value,
> as there are no populated zones between them.
> 
> It was the non-bulk page allocation which had this problem and which
> was fixed by 3334a45eb9e2 ("mm/page_alloc: use ac->high_zoneidx for
> classzone_idx").
> 
> Change it thus only for consistency, a bit simpler code and to prevent
> future issues in case we decide to visit all nodes one day.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/bug/linux-d5d47ae9-75c8-4360-b07f-3f3b3e0d53bc
> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
> ---

Looks good to me,
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>

-- 
Cheers,
Harry / Hyeonggon

