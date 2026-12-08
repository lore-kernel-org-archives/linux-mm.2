Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48CD3606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=doYpmwcy
Received: by kanga.kvack.org (Postfix)
	id 50FDB6B05B5; Tue,  8 Dec 2026 10:18:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4E7146B05B7; Tue,  8 Dec 2026 10:18:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3AFCA6B05DD; Tue,  8 Dec 2026 10:18:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1A3036B05B5
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:18:08 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id B17B21A0BDB
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:18:07 +0000 (UTC)
X-FDA: 85521171414.20.2D1AEB3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id E9E7320016
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:18:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=doYpmwcy;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743086;
	b=s66gRT0V7LOXtK5E+h2RA+1hMljQOvkDyYukvOLG2MC/UbiAuy+sOerdi6xpfXh9OfhNxM
	UYTKdQ5aC7Xg7j9BGGDvEZww4JjKc8/lakKYWhVdbT7BoJui6spZWK2T5PewN7Pg3iXn8S
	/YgfpuCBKkX2Qb6GLzg6YpHLG/tGGWg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743086;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6QGFEScKi5Ff33WYQwqDx94u6p6kOBkmNugxmd2QAYY=;
	b=KLzvDzn/O1PIXenlv9RoMEOb6kpW84UXoOgfR3oZjfM1oUoG4zJu2PtyaKvs1KApnR9WIY
	hmvO8lc9qStMqCDjvNlo876n3C/+50rxV5aF1/jsvAqA4gZRMWXq02hZqlSikZtk3esw3b
	nvjpDauGaeDJP4GAjz5qdCvmKB8cidQ=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=doYpmwcy;
	spf=pass (imf03.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7792E60120;
	Tue,  8 Dec 2026 15:18:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9401C1F0092B;
	Tue,  8 Dec 2026 15:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743085;
	bh=6QGFEScKi5Ff33WYQwqDx94u6p6kOBkmNugxmd2QAYY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=doYpmwcy0zEQuBhatgkeSlNghKLMPN3yr1x8SAFwp3irJbJg8v2mlgx9ecxdOH9ze
	 ZlmqaD2HS71CcM2XbCapBOdXa4wpZE9y5Hf7s2HnFYNq44wcsz4cQkgKY2QFPXEB0A
	 LAHYde/o2bS3JGuSL2ZHgjP//PhDqoEfHgkDSCeAo/U5H9USoX6sP/Ssmi8aUofukV
	 9Rex5OizxGH+LS0HBdxYC2UpKgVzcP/sL9O1YyCk8kSNWOnFunRZvG4lBXCLQh9EWS
	 kTv8q3j68/FU2AjMjAmm464BR7C6vswE9o4O46LcLvmXIGbJgoVRwoUJcJZkRSJuDp
	 m9E5leESp0Abg==
Message-ID: <aa827ed5-32db-4130-8ab8-c01f82a76ac2@kernel.org>
Date: Tue, 8 Dec 2026 16:18:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/hmm: fix premature -EBUSY in
 hmm_range_fault_unlocked_timeout()
To: "Gote, Nitin R" <nitin.r.gote@intel.com>,
 Linux Memory Management List <linux-mm@kvack.org>
Cc: "akpm@linux-foundation.org" <akpm@linux-foundation.org>,
 "rppt@kernel.org" <rppt@kernel.org>, "vbabka@kernel.org" <vbabka@kernel.org>
References: <20261201130627.3544416-2-nitin.r.gote@intel.com>
 <d6366ecabfa27eabbd7a63798b317f72673c0ba9d6a3b97c400589c17b1734cc@mail.kernel.org>
 <EA3PR11MB4063210A7B3C2042121D6381C5D0562@EA3PR11MB406321.namprd11.prod.outlook.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <EA3PR11MB4063210A7B3C2042121D6381C5D0562@EA3PR11MB406321.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: E9E7320016
X-Rspam-User:
X-Stat-Signature: nbf87ck8psqepgryyr9zwezd97sckctm
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796743085-162112
X-HE-Meta: U2FsdGVkX1/sMl5rRon4GDdyK3hZdh7/dNJ0+Co283SIo2tjIT+9tVs8fRQvJgkTRfTFe1gqIQyGOR6TguXBH2zGfFzUmkX6kxc4onEIKnUd8ooROi2E2UhPTnm5yBP/J+YylHam0Uw992au7eOc2zsdjQmjsn8z5a9jVbPizuU7eyK0W81GbxDBPQra+CS8O3r+SdetArHIAGdlxtZT2Tpdt5jSGVIkGkoxbsY4zyV7hTF1S9ZUQgKG03N8tkEdoCZNkX47N4SUt5oaT2zF8Xic2ZqEa5ui32B0JLaD+KCXO3aZysCziuADZQfbo+5ow90LGuml/1SSkvr5iAjtCAElG1eAWB6sJKDHhmZLCuW7oJnDmPp+RkzJfrKHfSxyw0UZCG+o8swoJzObfZD8vrU1MA1HtpPdnfE13FM3hNvnC3cx8EYK/XfJfgjF/ku/oLw6JuUSvoh4u8ADma8Q6gFXW0/rBstJEDoRZkGbHWlf0XlhXHl5lAle7Cl0ROwdJX40ToIoabvGvCfJxykRH+XipA0EVlC2oR82iMxPVuXxPU/258NqMdARITlfwVoc6s60JsgZbxdBCeYf8y8HrzY5Q3/NQIrtMHg1Jb60/S6yxTh3lyhANrIry1ksPgqynpXzz1V+lO3P2b7rEfwEJQfBfWocUQXXEW+jj0nSmEIVmp4EOQd6L6jD2qwQqKNbVDli8dZ6mtLOgs/tMN030koJa2uIRdabHXs0PhumCX3WGomWLEQMRFxxwL84Tf69PXG4rDua2oCTWPeM9X3I87JqhWNYzqW1JyfSozR0ie7JM3zLuaGhUj0n+FA3V15gt589IJ46bzVl6jbqWV6czlOdZy+Iav/6XpepRXO/96u7jP4g9wTRpf1abAYJ8sreFmRuNVP+as1AxlpBzqm6lD7EGlv+dnKhwilW8O1dRFqsZ0AffDaoe78AqAw6jZVqdVxGLR21CyVGrNOVAiu
 gHvNTE9L
 lFzhW8Bb9ZWgckX0FqvfoN4mnTDG6eKOqtGNQGriMlc5GQpvOXS0uJTevMIa6tkZry1IG47ei0+2HWH/LbM4UJNOWKN7SlLNZSa0B//zjKkkHJa+nJ12LwqQfOObNmNe8Nx+5BTdp+tndnrxFKAW9ML/SWDnzrx27mYIZx2wYJ/P48H1O7Is8xiSBmxLxjYObqr8kRY8TSEJ0PAJBWePNHdeMl0F0j5rxuJFCqgVTi0AllwDydibaVVEj6M8JQNHZH1yHK+JIJsTxaXAZUkYsUspDfCGCHBwQfJVgmukeWMKjukMPh0/RBVsp0AucBhYRNFLkQUlxRpryofFai4vXRtqOsLzltMaS8fMvH0w5Kein2lEXskXIcfvBi+5VoKRf6HgDOF5TFg0uTEExA/p9RjHgN5PCPcTNkFsOizsqoSONbtGfpXx0vRVfWyNF7OS9iK2iUmhIpbCa1Vklml3vJ+M9B0slX5MaYGiXlhzHv3/5MfeLNgrLSsfixIqpe7G1iPvu7Ow3Hy5+sSg12D1xpanM61XJqsJ92qFovqubuQDHUpjiLwwrh1HA4s+QlV5eZLrQnSucmfY+qN6MG4yi6YpRig==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 15:16, Gote, Nitin R wrote:
> Hi CI team,
> 
> Thank you for testing the patch.
> 
> The reported build failure appears unrelated to this change.
> My patch only modifies mm/hmm.c, while the failure is in mm/shmem.c:
>     error: implicit declaration of function 'swap_entry_synchronous'
> 
> Could you please double-check whether this failure is caused by another change
> in the test tree and re-report accordingly?

Please ignore, it was a temporary issue.

-- 
Cheers,

David

