Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 840FC606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 13:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lS9p+YmP
Received: by kanga.kvack.org (Postfix)
	id 6C9D06B05B1; Wed,  9 Dec 2026 08:40:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A2016B05B3; Wed,  9 Dec 2026 08:40:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5B74D6B05B7; Wed,  9 Dec 2026 08:40:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 2EF466B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 08:40:23 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 9C2C51A03E6
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:40:22 +0000 (UTC)
X-FDA: 85524553884.29.96DBEC6
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id D0EF61A001A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:40:20 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lS9p+YmP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796823621;
	b=A6v7+tU9OlOZlzbjCWP0vAOa76vejchOF5co36sC/qv1H6PpzWH0rY5Q2ms488WvqxVzdC
	Jui638w2YMdQZQ0HXohoxMbbHL8LNZrKZWMczmSOKGWzJbphLQ6qkStKjjbTbC8qVUGW24
	HlgreQ1knccaZsgRalzHthsbyYr6vfI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796823621;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=z4LDpP3c5IweNgL/6vdGeVojk1qUySAmkTJnFBpA55Q=;
	b=Y27dWhVag6zt/K9ULbcXY3HP7QApWkcaP4Lku2a+11UOj/q5JABVtc1z+ULbneeT/yeBMr
	l30cj2LNSQnFb9ltACKu2G4ACWx3B6wHcfoMi6jDLfccoogGhr9YwlsL05Dgv1bhUpgS2V
	V9lf8FQHvmTAwUW4SbBNggSkoy+6rac=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lS9p+YmP;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D01C543A0C;
	Wed,  9 Dec 2026 13:40:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51EFE1F00936;
	Wed,  9 Dec 2026 13:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796823619;
	bh=z4LDpP3c5IweNgL/6vdGeVojk1qUySAmkTJnFBpA55Q=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=lS9p+YmPOitYQDjQ6b3d4VrbMkbkIKXi3VRNNm9nFWHNHfwKgd+d9V2OuX91tAvO5
	 w9jUJ0NKDdgtgWjTNyKUleK+FtL0iNrk2ERYz8HCvOiywxY5m3K/6Z2cHhVUkacQuB
	 IfyBABB7ERe7my4RvE7Du7QfORy8V7lbpJprh84ggo2gh1+B+Z5wj8tvbs0fc6PbPm
	 Jq7UM4jy/pcDE8jSzDYzZGo9pZ0OQnunx1oATYxFyOaNVSw4Qv4CBDtKTnNoZa8qn/
	 qd7aFuQmPpqTuYBIKiswdEIPLkmm6DEsvUHJRNSZJ7AifuelPHGRgVZugyOghB+xlZ
	 t4c61OgiUSkIQ==
Message-ID: <d288a01a-6331-4e1b-a62d-e69966393f71@kernel.org>
Date: Wed, 9 Dec 2026 14:40:15 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hugetlbfs: fix symlink creation always failing with
 -EINVAL
To: Yili Zhang <zhangyili01@baidu.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, muchun.song@linux.dev, osalvador@suse.de
References: <4c45fdb6-94ff-4b8a-bff8-7cec14758cd1@kernel.org>
 <20261209133808.19727-1-zhangyili01@baidu.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209133808.19727-1-zhangyili01@baidu.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: D0EF61A001A
X-Stat-Signature: ju7cijnxui415feqes9kcpo7k7eao5n7
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796823620-345990
X-HE-Meta: U2FsdGVkX1/Q5XM0Mp9J/eaxrUYWypZLM1ZbsIqQQZq0sm0rL2mQ+UDVv2WnzNwmyuv5Skvh7F9SdlY7mSNjp0k4Csc5kKUTjbK5ftJzdpEl4gw29T3F+YTDQ2tMkwmxZIFimgsy3TteDxVfFWWGZ+JuppiQUgVNL1f8Jx2NRTQxy7gLvjJ5WzULroBqmmK3sX8ldEbF1Mdb6w/sD3n06RFfQUpZNvgHZ6juA62X7uouhJnx10pX/kU0UcuOAj8viHytycuU58THSRetCclIE6B95WSBByhJoB/uWUQWByl4zAbAXmmv/y7D/0dpZw1EY4FLM5Mk4oMma+NM5f//KKxYazHCewnIMTPo7qZYH5/yPGWmTgvjCZ7wj5FCKhbNxiyZz6qsV7KLIlmH+im/PUBOFYyhaW1sKX7JIlHZIKIdE1lPkT7bViQ3eKGJWbNgw5L0nkaKt1hxIWDy0oNDZSjG2hWm7vO7cNn6QLwqM+lZ592ERUmLAsd8DcHGQ5/7P0mBgBdpe6mvQw2X5tY48PyZaDhLqBw2AJLce5hrMSzfBnXeBlKYI7tVKf7QrAH00E3AVuHBPwL2TsqNBX4Lmel2FU5i3qJ2kA+YZAJ0HGKif30mKS1rlPl8WJEe9oQiOsHijxUCkB7NFmbeRsDW4qidDWnH4kcM/kLVcbUcvY7KUFLvYghXbX+GXoJEsqTiskkOOFwqKGXxJz6bMgtX5sfEf0Wvhj10Tkbe9WuIF1ovVEFDQ08oqahfT4CERMIeIRYbdWInvtJUm/QaRMlJiDeRJRWgweCkPTbgKNMmFnsTCBOfAvfq1BDuvHHQBoodrtOIW4DENqfUsV35yo6Bgk/27BHc5hykEyLlZQdMl43CZjpCcH4xqa7Ko7XZd7vKJJCTRHZ8/wChjY0mqFnyfsRb6NcQoZlyiwyyp98CnDgImnaG1AA06sFZCTIhGsaIajs6u3p/qglhA+u5FCo
 O+fPr4bb
 4DfZkpAUDCoEHN9+E0J64pMJMuP2rgp67uk3PKkGjpIa+r8pbpCXqFrYxoofrKP/gvjuWwzEw8taDcNgmIYiAkgqNpAcehd90YV+8trhhOhy7OXlVmYNp/pLXWbtXNSW9jAAPEuiR7/5mbHWD/v4OYanSfaszclGHOzMczMg2apoqyT0ctT3Djpa+Sus/H5xTsbdQUkQxn3HVlhmGo+3l7HJWHy1SY0wBNMtGeMDGJ/FiSlNQT4AJUZBx8fT3SSUkfSbrkqhG5BEg6YxRFNv5LkwK4BU+Q4MWPNKQma0CjD67wT7OZHKXp393UnsBs/UwMSQeOIgB9Hydu1I340uFY217ymrGOXkBOaxSzSObgx3vjZ3iXDmwW2RShhuL4/OUizsx+6JCE2KOymELEvLC95dpbNHiBfKqBV15sPpAi9ZlDNzUXnda5KHdYjpJ7H2+HWsqt6bHjXBOgOhrG1gMdk3sAhowgl4psrIxcgEcnrDVqGU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 14:38, Yili Zhang wrote:
> On 2026-12-09 10:16, David Hildenbrand (Arm) wrote:
>> On 12/9/26 08:22, Yili Zhang wrote:
>>> hugetlbfs_symlink() stores the target through page_symlink(), which
>>> calls a_ops->write_begin().  hugetlbfs has no write path, so its
>>> write_begin() returns -EINVAL unconditionally, and symlink(2) on
>>> hugetlbfs has never worked.
>>
>> Why do we care?
>>
>> -- 
>> Cheers,
>>
>> David
> 
> Hi David:
> 
> I found this while reading the hugetlbfs code, there is no real
> workload behind it.
> 
> I think it's worth fixing for three reasons:

If it's always been like that and nobody ran into this in real (with a valid use
case), I'd just leave it alone.

Unless something is really broken (memory leak etc).

-- 
Cheers,

David

