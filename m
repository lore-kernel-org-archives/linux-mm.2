Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12071606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 14:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQadLLAr
Received: by kanga.kvack.org (Postfix)
	id 25DC56B00EF; Thu, 17 Dec 2026 09:33:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 22E266B05C0; Thu, 17 Dec 2026 09:33:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 143EB6B05C1; Thu, 17 Dec 2026 09:33:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E85A26B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 09:33:55 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 822841A028F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:33:55 +0000 (UTC)
X-FDA: 85553719230.05.B0E2C42
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id DE2EC1A0014
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 14:33:53 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gQadLLAr;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797518034;
	b=A0koz/eh94NqWeXNTOCe/tiOCpsHhoft8GQuoUMsu3ky+C2sH9vu1y4rludfgbo5yz+apO
	dYo86ThJJVLH0uBWtp/jC4d4ifJyoNmY18DDLDn1+mMmIzqt3t2KxM+yh26JkMaDomwHfx
	wo4+2IDuTEdtJtiFBCLDrwh5Cpk65zA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797518034;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IQ93mJjvtTxlodYAwjvg+Ri3MuXkjzYlC6/WjVA2eCY=;
	b=pAaPtzUcZ6tvgH3Y5GU7SmeQwNdUQ/D8NPHXRhCBzORS2BMlyz/JdLQyp0SMT+g0AQy+7m
	bKaDV0UuwHPhtK7qtCENCIUqWBgeyjwI8jSBX2MXhdVI6GGD2Jwkr17NoWW/2+VXxOhGi3
	7Bk46xSyTHR1/LdC5/FZMlTOk3dXJ2Q=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gQadLLAr;
	spf=pass (imf19.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 14C5E4226D;
	Thu, 17 Dec 2026 14:33:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AE571F00936;
	Thu, 17 Dec 2026 14:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797518033;
	bh=IQ93mJjvtTxlodYAwjvg+Ri3MuXkjzYlC6/WjVA2eCY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gQadLLAr5e9vEWIlfKafhpFB9z08rBYtx5sycJt/FZizajAWv+ehTkOa25HYjBiqv
	 i9+Oig4Rqihnj4U+hMqKId6GMLiHRs7M4b1kWEQTHA4GCfk1FYcWEyfzGD0gMi77R6
	 g708/QjJ4aqqfwcfzODHIJUnXrhMUpPyPxk4TTseAOo4FQCbGU+6MxUvbh1DPzcPQr
	 3WfyWkSXQhTTajU8ByK8h7eruAmatgaVGoTwJpQrbpUOXzFgew8SrjYAjWofwEQ0xn
	 KtPNPtuhUiVl8m1uxz/867Z5/K/td2ZBZe6wB7w4kndor882OSYQg7DrNy86OIZ44Z
	 EMtxS+kw3MMJQ==
Date: Thu, 17 Dec 2026 14:33:43 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Wandun Chen <chenwandun1@gmail.com>, vbabka@kernel.org, 
	rostedt@goodmis.org, hannes@cmpxchg.org, akpm@linux-foundation.org, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, hughd@google.com, 
	Alexander.Krabler@kuka.com, liam@infradead.org, rppt@kernel.org, mhocko@suse.com, 
	mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	vincent.guittot@linaro.org, dietmar.eggemann@arm.com, bsegall@google.com, mgorman@suse.de, 
	vschneid@redhat.com, kprateek.nayak@amd.com, surenb@google.com, 
	brendan.jackman@linux.dev, ziy@nvidia.com, matthew.brost@intel.com, joshua.hahnjy@gmail.com, 
	byungchul@sk.com, gourry@gourry.net, apopple@nvidia.com, shakeel.butt@linux.dev, 
	pfalcato@suse.de, jannh@google.com, riel@surriel.com, harry@kernel.org, 
	lance.yang@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH v3 0/3] mm: avoid migration stalls when accessing mlocked
 memory
Message-ID: <ayPyoqXi8Z_zhnge@gremlin>
References: <20261216041725.3378564-1-chenwandun1@gmail.com>
 <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <54060580-ec54-41e9-a89e-5c63afdc5fd4@kernel.org>
X-Stat-Signature: 7jwrmsmfan6qss499xfy59bsdnbpzrdf
X-Rspam-User:
X-Rspamd-Queue-Id: DE2EC1A0014
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797518033-71683
X-HE-Meta: U2FsdGVkX1+Zs4Kh/b/aoQ9/8pC4vhhP5aspl3O42TAr95uTxlDIVDxPoK+GzKl2mPUrGaaZ58KgLVZQqzT594+SFZE1z70iTGc1Kf5iO8IXQOztTF+eZpNl62TLNsIAujdLDdBCyvdMPRejTMwRRyRGUbxFr2bFgMqvivjDRSRsuoYMZjuaCQ7h1DEXwZus7rSileqHYKVYOMavMgb7tJ0/zY6NkDqKcIKT3NYBWPkVq3q9qsJvPqkQTLKlwTGxMTNOHTnHrxYZGw36BK5UgY8wzQpMol4f4D7aAj7kRwqnfoFDr+iGkLitQ32/arH05pElwmeIIxEbVe/0olTISwG/CTIb3IyGqRSUIcGFH3FC7iMIj7qm88qArQ4FmgQj3+cXvyxmXwA00re7E9LXUv8fFk/MTmsmXZCp6PvK/FF8mIWTChcXOQwArw63A527fa7GbhoY1EKLrAvZmHCAAQqZOjTOtOij4RE5Y19eEaQICMzYS6ch+nOww5y56GbZZv4iFeLfKG9rpxriPnFf03G3R6JVi+9nRhhnCMlm01oSIHNTi/0CxZkAij2a7CZ0tfePsq1Q5MVsz19AehziXsTrWWLllIIhwnB5Xp22PFC8dVniyivgwhFpoIlRGuW+9imKwHvrLQGQOb32yoE10a1CnuqwyqCMHCUcQA1I5prHVOQQYv6GOttlUHaShgSe+rYHCUrLQgOVAcz22drcHyjcU9Cy1DXHP0RgALF9t69cwtInslxkReimDTe/ZtfQmqzJhT5Vz9aSe0Z8oFvTpW3KBN0LgiZm1swdPi27R5+rD76xiJs7Rzexlo8FoPoi7IrrSGtKhS10+8sbydpMCEDt/ZUD2rrgPMj8CbdiRJtKy5wZUCMA0FCktP4QU4dqkXJ0wrj4azU37XN5xuksl5HzneFu3CAg/yaCogARa7aMXnL+Wedch7mb8QxCKl38G99qkKG9mHs5/7grtvl
 /aXgKShl
 U1L+mLsT5t3hjdIFf1RVLLoaTy5M2sqqVoFWUqm5f3q50HFXBLWcGddWPE4A/GnJPyXFV1kDxp7Y+7oC46n8M/ELLBHH4llyxWesOWjYdusHPGfLmcPaXZ5uFGpSfpwUkYyBs8V5ljWHRRCkUwtcgM1wozHsEbF53ep0cHTcAGqXz+OuspWC1cjUcM8c/YKQc8TMSCuPLY18+/85Q3tXigbRD0pYW2a8w7SuvTP4ApD/F4S7JNvdFNQJO177OiSLpKh2XMxhAMEKARoWOjuKCIaA7HSFO+tnUg35zbnVq2W/yO/FtZziSX6ST2Jyp5lMmgeNzUuE+Hu7KLAWrVJ1S2gBegPVpROuNgWJ4ZDLptS6YZ/znTZmK+u8oc/A4wLe0uxlMVktWINF7ID53g/cjctOAJyccAN28/UzNtFet48fhjkfWSFZl4WmzywoAFOgLREKdlHvnebb61Msfry83FpGtBIYOaYSgSKTn8dwd9eJSDK8jWZ20QlSPZPe6Q7LpeZ7W1XiLFqcVU2HDvY55/EbKNK3C1H9o5wOhQs7HsWE4DCl+zHU8B4qL/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:32:04PM +0100, David Hildenbrand (Arm) wrote:
> Why is this so complicated? For try_to_unmap() we already have we already have
> TTU_IGNORE_MLOCK to decide whether to refuse unmapping in mlocked VMAs (and to
> restore a missed mlock while at it).
>
> Can't we just mirror that for try_to_migrate(), and fail to unmap / install
> migration entry when walking the VMAs+page tables?

Agreed, but I think the more pertinent question is - why should we bother
looking at this if the author ignores feedback? :)

--
Cheers, Lorenzo

