Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE768606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 06:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YqWrKRhv
Received: by kanga.kvack.org (Postfix)
	id CF1896B05B2; Wed, 23 Dec 2026 01:10:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CA2666B05B3; Wed, 23 Dec 2026 01:10:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B6A396B05B4; Wed, 23 Dec 2026 01:10:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 372CC6B05B2
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 01:10:55 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 505AD803A9
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:10:51 +0000 (UTC)
X-FDA: 85574224302.04.893B13B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 6BBC6140010
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 06:10:49 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YqWrKRhv;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798006249;
	b=XOsoAMGsCBZOe9hz8ZVE6co7+qD9/FmpVWG3IW8CsA23v5hIyNKexmznsJgMXH7GPMIwRh
	bNvJ/rQOo7UpOpfnpzqrMODD1XvE3Ax+bPOxdO0Hl5V8cqNJlL3ZOCaMR/0gMEf4cNtsPk
	zRFy+92ACuYJAlMFfRvW8UWt7T95yAk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798006249;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XUMzsOPc1XwtJoA+H8JimA2ykM08hI9ntO7S2Y7hx3A=;
	b=0j/DzOGu2nHWO3r6J/V1mwsxBqaU6ZzpZoUWNrOA5lBQJHkSjfICdU3Xf1EAiZGdQhS0fN
	BXEaBji/K0zVrxmlWngtZv6huu8LP1uvRBQ0Ofe4PSmtOTAnN8up6vWSlvOVDxpXVvHtbE
	ZKDpeUudcIoESQCl3O8ifcF2YNQnomU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YqWrKRhv;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D5D656144B;
	Wed, 23 Dec 2026 06:10:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36A71F000D9;
	Wed, 23 Dec 2026 06:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006247;
	bh=XUMzsOPc1XwtJoA+H8JimA2ykM08hI9ntO7S2Y7hx3A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YqWrKRhvwMP4YXH2Z8LUo42VK7siFhDolam6YbYZZ2skYvh7cfDjXgZ4d76eGwRK1
	 +A9rkBuR4+hV3knYNKRAkQLG0CFO24l6+10OPXixMVhCiT12GzN2eE0twVLkwhsSQ+
	 bTiTn1QFSfEvW/FqkcxpMWSlOvJGULGKqW5cV+qU1Ohc2f9Sy6Uq1HMsfQvEEmeJ5h
	 giryspVS64jHSz6Hvq2FqfrWJIKpxOxK4S5YZ68SwosKsy51uX00vZ7Jx1WZg1nhCp
	 V2z8kaaHkABPSf/dlzbv38NMj/cTFHWGZABTSGEgW0EKaVVvefvnQqb2tJrrgne3/0
	 6X0hCHG0T6k+A==
Message-ID: <e30d5169-5933-48df-954d-7d907cbb9f15@kernel.org>
Date: Wed, 23 Dec 2026 07:10:40 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [linus:master] [mm] 8ef1926aa7: igt/gem_mmap_offset
 assertion_failure
To: kernel test robot <yi1.lai@intel.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Simona Vetter <simona@ffwll.ch>, Chris Mason <mason@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org,
 Mastan Katragadda <mastanx.katragadda@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Chris Wilson <chris@chris-wilson.co.uk>,
 Tvrtko Ursulin <tvrtko.ursulin@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
References: <20261223100244.ef5dbc00-lkp@intel.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261223100244.ef5dbc00-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 6BBC6140010
X-Rspam-User:
X-Stat-Signature: efsjbo1n4kz4wjipxgw4799uthru9hk3
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798006249-148977
X-HE-Meta: U2FsdGVkX1/t6D8v8U5LTL+hb2EC0A44jVvT423gYJRIHLxX4hSAvbY3hJXFamLjl2zRVu9CkLoLjtIvjTsbKN+dHaNcV1tXUVvz+f0HoLkU1GQAbuA6iOpNTUMXavuvsv15fbZXzlVdtEJPw094kUSZEOezgvFkjtrlq6EmcZaHSfdEyTQzrrHfqZNO+ExByAWahYv6w8cm9kmDGp59kE6+g8a7KT5752LF9hZur0iIclZlQidmBlI1Pj43dfRDDyB7ElYFAYcWlUHoKSpapSSbe9gb8F/aeWhOFLqOVE9zAxOc/Gx8nVcAWqSgVGqbBvY3/6kD14iiyZ2BmaOfVDe9I6iCaX+RsFjfxdrgPe6mEBg4U6uu5qBUbVPDXe7NUuH4FMKt7x9344fwxuXNSlr6FAlHC/EvjRHhneNo+ATPDyKrYKdqYgpllrfOUE1m+OsAHm2uF5se2iPQlTQddeA0hE8GHpEvt1KX48jBLRcF6mN1l5l1CUOlB819p4ogKm3vwbTvNBtuzQ3GKn7lQHS4yTOHxj6NVF3/2RNBsDz4oxzYtICPuo/GATMhCflfnZfzjslU1RKuI7Ui99zJO5mLjWxbHT5+KgAHmGAv18jcvfGMpEIGmqTpv0PvUgiAgqEx2cJhWv9SfKcHMbQWIKLokJfNL0Ielh9JJsH7RPLZy7OZDGgn8EQDM9X1OpmFa3Sg8szPt3oRiDrn9GS8ZO/pcW+4WlQsYpehhpedw1UiD27ulvA/KDXcdH3JidPZcka72LLZx23+keCo23j8UpT7f0dha5yaVESwMPgEoeTFYOfocfGVm9TKtEw0W5T+1tZMjjEth1yhy5m7OwyBgkaHCIrbKznwguOPPh7iTM4UmLz7ywsPLw0X0HthotUf5DSUkJtno0t+LPy8DmHmU9PikCQnQMIOHlajOcciSqaGbdVFlZjzyWesUhGrdRSrHph1fHrJvwifVSd7cOV
 dWiGTb/k
 LEYKROmrw4cQUrF2WcBxDZVKlApRCH4+JtMFCHcgmAM+RaX8dGAKS/gFNF9P0rLgMhnyf66I9cMQJG1UtOEhdx2ln5ic3LNtbvvNNFylWzMYfrmOfRHR41RxVDomLtdtYoM83bIuvEBBshKXGjdUfvXN891HEZ1MeHQb26Doi0qi5mijLVlEQWKSBksPwxMXKIv1r0s7ELolfzVEqODi676PxXuaXkIeFACbJfmqAkjquCAea3pmYckEWtfzf05fkNc/LK0AcXAgcPjgcDq9MeaRq/4TcKmtzCK0j5VrbNc6mc5TDe5pDRjxMfJ7Fy/VdpP1zlOm5YbY5lvetLXUQhZB8maY6sRTgGjnqR9YvTI1qJn5AajtCHrKpOM3srqKbvosRNHZN2LvxZ/7rajCo/1V0QbjL8kqtwFDyKkMlWQSAAwuUBZgByCncPoNyMml23OzykmS+z01vvo8IPZGdyNB7kW/qXOao3e8Mbu6KqBJzBQ/RauwK9PLsJSWm3yk267pxOk2wirmKx5VjeOliuckKFRzHaOqKN3cIp10SoDM+YLDxKaLXmwlJJJCMSkQinXPAkmkpakpaFIIe9UAg0M0WAUxFXBxnYjv6zwWXpG4Xupxpa6gFQpp3UG4ilCzfTobT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 03:20, kernel test robot wrote:
> 
> Hello,
> 
> kernel test robot noticed "assertion_failure" on:
> 
> commit: 8ef1926aa7735ab22291ff1b5cc379e7b50b1db6 ("mm: check permissions and bounds for vm_ops->access") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master
> 
> [test failed on linux-next/master 742bc5bf1c12d4ca86de3d45fc3347781332dd54]
> 
> in testcase: igt (https://gitlab.freedesktop.org/drm/igt-gpu-tools.git)
> version: igt-x86_64-5f58939ec-1_20261220 with following parameters:
> 
> 	group: gem_mmap_offset
> 
> config: x86_64-rhel-9.4-func
> compiler: gcc-14
> test machine: 4 threads Intel(R) Core(TM) i5-6500 CPU @ 3.20GHz (Skylake) with 32G memory
> 
> (please refer to attached dmesg/kmsg for entire log/backtrace)

Expected. A fix/change for the test was sent exactly month ago:

https://lore.kernel.org/r/20261123211018.12339-1-david@kernel.org

-- 
Cheers,

David

