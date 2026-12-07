Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D020606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:42:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S1yfBq1X
Received: by kanga.kvack.org (Postfix)
	id C0ACF6B05B1; Mon,  7 Dec 2026 04:42:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE2416B05B3; Mon,  7 Dec 2026 04:42:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD2556B05B4; Mon,  7 Dec 2026 04:42:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7ED3D6B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:42:02 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D097BA8639
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:42:01 +0000 (UTC)
X-FDA: 85516695642.18.4BD5BA0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 1B847180003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:41:59 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S1yfBq1X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796636520;
	b=ndeO1HmlZrWXZ56c+LyB8vZYcmu9tia7Xu3wpa+UF+ov/iWvS4WMsypaYWvO7xAe8rWe8o
	NqOGe7zzLizPAarrfL1rYLg1ExotjehAOC54DQo2Lz0+Mh8YzSorOoRk4B6QkBVC3PVil+
	onI00xuUdBHQGTTNgK9L0GEcFCP1uIc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636520;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ae9YSLfDaEz2XUvnn/f+zuCEJb/IlcSa8KAdAak51mo=;
	b=w7h129tKupwElKau1ir6sp9WgW6ApxG4Xic13kZuT63fsWG7JQs642Vb9aHHW+UyZBw1hq
	QTrx0GTIR8f7zkGXFtAb1RWD1xcsmCteuu47iS5RzYiRGfeR62Ew5DJuRulfHTxjABgtNC
	kpZLVQZgbh6M0/YKhjR24zk+zW+440Q=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S1yfBq1X;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9614260112;
	Mon,  7 Dec 2026 09:41:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4561F00936;
	Mon,  7 Dec 2026 09:41:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636519;
	bh=ae9YSLfDaEz2XUvnn/f+zuCEJb/IlcSa8KAdAak51mo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=S1yfBq1Xzyzbp/V0fTFOmTEVlkzm3NXZSmXFlRlGuVsbh22yUyUiuuDd00ehscIdu
	 aOuBKnjkolL0iLWcFQmbxGeYD+k7XfO2DtMC5CFXDFfMQwrkNHlr6a7DB8WFhF1XuS
	 K98rgfVnoa56RXAp7HtkCVH6XsSwdRGhyynGgIQ84vLX/bipDj51gha91sZMRKzhhD
	 gfz1bm+bW3ectWy9wGBali77KZrKRnSVFBhnhh+ZPgZJiWgwVHWjuJ6NZJXNqmvyv/
	 EHin4Lnxmmj8cbt4l99DEJQSQue9N+OXTMB79+T4B0GvnBt9UTgkR0vT/KmyeC6eIv
	 mLlfrNyoPkpBA==
Message-ID: <1cddb907-dff5-44b3-bc0f-b72651f8bd3b@kernel.org>
Date: Mon, 7 Dec 2026 10:41:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] mm/rmap: split try_to_migrate_hugetlb_one() out of
 try_to_migrate_one()
To: "Garg, Shivank" <shivankg@amd.com>, "rppt@kernel.org" <rppt@kernel.org>,
 "byungchul@sk.com" <byungchul@sk.com>, "rakie.kim@sk.com"
 <rakie.kim@sk.com>, "vbabka@kernel.org" <vbabka@kernel.org>,
 "harry@kernel.org" <harry@kernel.org>,
 "ying.huang@linux.alibaba.com" <ying.huang@linux.alibaba.com>,
 "riel@surriel.com" <riel@surriel.com>,
 "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
 "matthew.brost@intel.com" <matthew.brost@intel.com>,
 "surenb@google.com" <surenb@google.com>,
 "gourry@gourry.net" <gourry@gourry.net>, "ziy@nvidia.com" <ziy@nvidia.com>,
 "jannh@google.com" <jannh@google.com>,
 "liam@infradead.org" <liam@infradead.org>,
 "joannelkoong@gmail.com" <joannelkoong@gmail.com>,
 "mhocko@suse.com" <mhocko@suse.com>, "ljs@kernel.org" <ljs@kernel.org>,
 "lance.yang@linux.dev" <lance.yang@linux.dev>,
 "joshua.hahnjy@gmail.com" <joshua.hahnjy@gmail.com>,
 "apopple@nvidia.com" <apopple@nvidia.com>
Cc: "Rao, Bharata Bhasker" <bharata@amd.com>,
 "kinseyho@google.com" <kinseyho@google.com>,
 "weixugc@google.com" <weixugc@google.com>,
 "linmiaohe@huawei.com" <linmiaohe@huawei.com>,
 "dev.jain@arm.com" <dev.jain@arm.com>, "fvdl@google.com" <fvdl@google.com>,
 "usama.arif@linux.dev" <usama.arif@linux.dev>,
 "kmanaouil.dev@gmail.com" <kmanaouil.dev@gmail.com>,
 "linux-mm@kvack.org" <linux-mm@kvack.org>,
 "rientjes@google.com" <rientjes@google.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
 <20261126-migrate-rmap-batch-v3-2-4112998fb472@amd.com>
 <d9be1276-f380-4413-a27c-076072d2b2f7@kernel.org>
 <594ab821cc50fa7d54010c2c9f8e447b3d9a23a4.camel@amd.com>
 <db48abaa-b48f-4e9c-8b88-3b6fd64dd9ab@kernel.org>
 <7c566a3d793dee253be6c17ec01c9b732d5b3a9a.camel@amd.com>
 <d749c281-9494-4cb3-9cfd-2f75ec1e37fb@kernel.org>
 <bc13863f02e595c464545af3a2c8ff09c349b03a.camel@amd.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <bc13863f02e595c464545af3a2c8ff09c349b03a.camel@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: nnty96go38za75o1rrezhncqyy1qyxd6
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1B847180003
X-HE-Tag: 1796636519-613185
X-HE-Meta: U2FsdGVkX1+3/XHMjkd61TywHavNueuWDdAGinQJZP2bIQJJJ8AcGzLX4c55x3aJ7Om0prYIhsAySzQ2bYA76j/hQZR9b/4Y4RyV1p8xXj1aAJNVtoYbfZMr1Ouaps/OaUQGatzw2ocQXdEsMowtx5DMfL6RRf/QeyWOp5OpPndq/u9l0Wt6px5zvNRE+vkIwaATk0hZgBjgRv3dZRKz+1VOMnvwVzly081rbXeJvvLl4fX/zpbPit+SIZCrI3CcDNFMXqRh0NWjmlc0OxwPUkYd4jqeisOALbbRtsfguMLEsqiqQ4CpW1O8FSF0zztxidsbWWDgxoj/NiRXytafTq5t2bL1GCpoxhWmaqzHGmiNwzJjZAHs97HUcNZHZj2uDoYVC5iFeFYxF3nk1bdaY9G+m97IcHRnWvXqofJQ8gkFwdbbcGhsphSXlHeDFhG3RgUajPt64eVy054BVnHtBWv1iQ5OttElv/p4M4RKiGh5ew/s8qwRVkyOyml5GsTSoMAF1UMKH5SIPg8ie+xPRDOoiMnb88LyfHrFgkUFi5QDeLQKiTt+VyS1+w5vcaIBNcwRkeTUaVx4KWhu9mGv0MaYw/NmFvFidr2eVSOiGriIFrVDHGZjLK1dIg8brDirg6+S5oxQl0SDkbT4BIjpsH4PGbpBttyGZBBcXxW141cBYUdNNhvaLK2L7MlYR70WMVIYAbj4++MRtUFZg90JCJqkoQ6ySjT3IzYuCBtkPYtdkc5udrUuGse2abBd2lM2KzBZDQa/vZK630sV6VH5MCJW9qqIRr0r0GECk4bAkcMCsNFaxeGzgQ9VIbBcxxuCv/x+4ATDxr3wXb8KsNsH5LnP1wuyfJTwsuc7/mOxlPSBFLrEqr2F9ZeWTDDRq7tK4cA4ibaWU470mM/WJxOIqxfzvAHM+TEXM0JDd3dQuXd7xzke0+rS39xLK2FEpUpQa28NK5U9UB13p+h49cJ
 +ms32+yr
 S5Wsq5IjOuIArMxjqpfnw95/h/TKjCE3z1tXSchEynAUtcJrUGoT2dqIkfAQ+AT/QYv3nsbu+DWGnlv9iR8qlmr7sjcHWLYWpFixyKrIKy9QSpw8WEPN+PXX1Yy5xULxou0T2UJTj/ZMi6q3TEEeLTHm8bxzz7Y8nDcwnfbVT18XT1MOklk5jem30UFY/2KARK2NEbbqowiTtQWqMzt8XXjU1NpgpteZCkumwWy0ksJ0+GxphM+Yx4CYlLNoqJ233gvG7dBGwOVgeyYcGp2mOZ1G+2fWyfkz0fiPx4qJya+QByrRBT8VlKY5xtIdzeHY2WVXhsd2Vz2rbiwZlavNT3fi/sreW9ztxynNq9CP1GhPEL+DRMdwBf+PvrvlBAc1BdWKFRnJwzSCNLFGVnmz8/8PIUxXGl9FxQlQ2Q6ypkiqbZbASv/RZ4b99BPwRMXHoP3T9TR2Rzd2M63BegAiCoYDXjncUd+YFDt7CoW4xW4JnzSSm+GY8f8Z2xFq/eSf/8U9cohOPwCHbON0CyRkluWxksyEM5Fhv4FXM5P0JFw3WYbcv8JUPpi/098+t2JZhHPhnqHSrwId7yZSqHJZO9DCim8d9/NoaRJwJkK7vFV1GUKs6ZPCU8QfR002Mkiny3KmkzfnUG/VDM28=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 05:58, Garg, Shivank wrote:
> On Wed, 2026-12-02 at 16:39 +0100, David Hildenbrand (Arm) wrote:
>> On 12/2/26 16:28, Garg, Shivank wrote:
>>>
>>> I'm thinking of something like having:
>>>
>>> try_to_unmap_hugetlb_one(..., bool is_migration) {
>>>         // all duplicate code
>>> 	if (migration) {
>>> 		// migration related stuff
>>> 	} else {
>>>
>>> 	}
>>> }
>>> then just call them like:
>>>
>>> try_to_migrate_hugetlb_one() {
>>> 	try_to_unmap_hugetlb_one(is_migration=true)
>>> } 
>>>
>>> try_to_unmap_poisoned_hugetlb_one {
>>> 	try_to_unmap_hugetlb_one(is_migration=false)
>>> }
>>>
>>> This would remove the duplicate code and also easy.
>>
>> Right, I was rather thinking of ways that don't require us passing booleans.
>> Maybe a function pointer to give us the new pte or sth like that ... not sure. :)
> 
> 
> Perhaps, something like this:
> 
> try_to_unmap_hugetlb_one(  ..., *(set_entry) (..)) {
> 
> 	set_entry(..) // callback to poisoned unmap or migration specific code.
> } 
> 
> 
> hugetlb_set_migration_pte(..) { // migration specific code}
> 
> try_to_migrate_hugetlb_one(..) {
> 	try_to_unmap_hugetlb_one(.., hugetlb_set_migration_pte)
> }
> 
> It's a bit more indirection for just two users, but the code stay
> in its own function. Would you prefer this or previous approach with boolean?

I guess the boolean is simpler. Once we'd have a third variant it would likely
make more sense.

-- 
Cheers,

David

