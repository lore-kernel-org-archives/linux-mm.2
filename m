Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6639606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXogA5BM
Received: by kanga.kvack.org (Postfix)
	id F09786B05BB; Mon, 30 Nov 2026 10:34:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EE0986B05C0; Mon, 30 Nov 2026 10:34:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF6F66B05C1; Mon, 30 Nov 2026 10:34:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id C45696B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:34:45 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 64519A0A3B
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:34:45 +0000 (UTC)
X-FDA: 85492182930.23.DABA351
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 8BA7918000E
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:34:43 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KXogA5BM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796052883;
	b=GFeUk/z7p7nFAbUeBBPLD2Dj9nszu/rYeytboU4LrRo9gs9wrQUijSfbTaFTQ4EE12Nox3
	xDB9fTWHL9if9LjEBYTOaSoIiSKZ6icua7ovAivLIHB0R91Kt93YcDY22A5N6eNQIkArs0
	45rR5JFZlNqQvX7PWM/cCGedHyqrbtM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796052883;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vYLm+YHvs0ObCNkoBC4N27zRzsQyDur5PSY7ZRLURV4=;
	b=MkVui84O/8J4Lpcyodvo0AnTzydA88NOtikFG0xGVuKIpMqLk7ydZWaJGWi+ayMHHEYGwy
	kCELscodHY71Y5WtOB6bQww+EBlA8qDpV4tmVmmYqRALiKuEGQ6+B7rLWc4E467tGHr72P
	0yJWDaosYgjYzCF/Bme4QcIedT9mo7U=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KXogA5BM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 19E5861D53;
	Mon, 30 Nov 2026 15:34:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099AD1F0089C;
	Mon, 30 Nov 2026 15:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052882;
	bh=vYLm+YHvs0ObCNkoBC4N27zRzsQyDur5PSY7ZRLURV4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KXogA5BMCiv4GRjRIZ0qCcmTGk2sVMRGqoyBp7Ny6Ep6sJypHvSdDmriMLWzWfY9e
	 m2G3M0DJs2JcsTHZBbjnLYEqbK+NBAr1E0m8E+DinPH2KhgFQFyv2YeAxv2xqywmME
	 iqjSdpqdQgAl8VAhdb6JbTCcrWMULLFUXCml/H7yqBenPcQXYPP7Vfc0k0345vOOR7
	 F0KbEAfEhfBaA65Uq3xK8z0jEiZ6zoQNCyInwYLYBiBdDFp1qXbyJ+d+Td453o9yMM
	 vwqQgMfC2pjPpui133dOJ1BJq5XRSSFVlZV5WUtQvEReOgnYxF1R0EezhMIcIDfhbj
	 XZhCG0VcXTZQA==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Zhenwen Liang <zhenwenliang@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 linux-mm@kvack.org, Lorenzo Stoakes <ljs@kernel.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Michal Hocko <mhocko@suse.com>
In-Reply-To: <20261130125301.211855-1-zhenwenliang@google.com>
References: <20261130125301.211855-1-zhenwenliang@google.com>
Subject: Re: [PATCH v3] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test
 before the huge_zero_folio load
Message-Id: <179605287673.9226.10830095458231690852.b4-ty@b4>
Date: Mon, 30 Nov 2026 16:34:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 8BA7918000E
X-Stat-Signature: i3fwg3zqnrgim4p18bouptrihi39dman
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796052883-349231
X-HE-Meta: U2FsdGVkX1+GM4QUX8RSfHVHjiqLW8amV15tuKpbJh/RB05fEqkSB6XgO7RUSWVfP6MxtacO6+qYB27TmbRwFZhRcAbfZSFiwt7/u2lgWuI1YDHyN8guxlFPPgJv/FOtuebt02xU1ZB6ezfuXqMju7ML2o+ePJU/+yEmnbtxEbQ9wHrQkBJqHd3dB2qglJzmY/DF1i2hNb8FMXmozZsAMtCW3YXKtA9Cb5nkhPRR1ft6iGBVrhlLJye2g1LnfHXOH+KuI+QfT4usyYCy5WptabMgQsXHXeGdOq/AOQnFc4xNBvmyr1drhQ+KIynv6XNQkEiLuDL6vuq1vFEVlw8G4UxoELEjEJlDinAz4JJEYLDZtHgER++ap3yJTzubipKvJLuIBuVnLaitaI+0v8BzEXsAZ44EZeyk7phfTh+e6Chw0LVlL1ZwbhQWuCfDhKaovmt6CjOtse9D9ZOfXYEifgm1R6kYgdL+JwKFBW1+uEbfxrycx4dxRpia1hpvnUt0hoEgFQgRFooX3x38gXi/Eh15Tuac/GIR8ZL8HfMcVS76KEyayIfbXNEa908WYnH7lMp1nBsbYVwwEpYOnSsSnJ1V1z51zeswH4GYZcWpCrHjtor3neH11glHNwtrt3+r/J2X7ZksLQClsDN7J5lA2hXxLlmNlUZ/uEbWM2j7eg7FlgNRqdTBcvbSsgdQTT0+x3EqaAZquzfE1GterW+UMSSzd5IPrR68Mez9oWR7lFG/LmEIy8hevo9R5QdQqRghI/hjdkS7GPLwFRWLw0Hl67PNQPp/Epv9M80jdniapCDDLTEWi19CDfIkHl/FpQAUNTard5Ulb5b4ZFD10CkdVm3wChOSQo1FY/gNtZsvF3+l/11CgOaOl0aeLwDrfeBJpGBEeEy+DmJpaL1Lu86ML4yisVnWjwHWI++ZDaA97mwvsmy0hD9wxnm6c29SOJ9V3hwdjCFv2/4vyfW/baK
 sgUMbJYJ
 Ok1b2kanuhUHR/TdbconFQpYayoaJprBkk2Ror/bjWNgQkNmj/Jp48I9+rNooklz+fixLkmE27J4gkrech2/1RT/p21w0roE6pwcHgZSu/GLUILtZlPD5mS0kOkhyMI30nydXNGXfvKvBGSeJWorpPAiu0DQR7jGxSABxlISc9Ek8lTZ4Hrpl7Xw/drVGokGSrrnyytyXz5WLfz72CYZ66Hr9DKjbbM/I1f4ytSYi0jGjA5JHr5MTIMMcXh/H88ic7/cQTDmTHw9lGIOhusUU+VUrXP2nordG7YTIeutehvyQTcUy0xaLB7UAngDxnwN9I+8rcjXg8O8Su912iY89JH8Wpp9/JYxGO6OZZqtP2LCOFXPSQh72EeDDMU+j8G1ApZ7bc7Lk+oaKBKP5EvbSCgxwQ4sTTSYLVu/dB7L7KMpL4A91siay1lhsGPs77KLcy8ece8kwdhtEwrZ5kE2jURPAiZF+aGqN+RS5UQbtg6E/9Z6OLFzKfWpBffdP0GHvvpWS+nxDBp2gmuY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 12:53:01 +0000, Zhenwen Liang wrote:
> With CONFIG_PERSISTENT_HUGE_ZERO_FOLIO=n, mm_get_huge_zero_folio() tests
> MMF_HUGE_ZERO_FOLIO with a plain test_bit() and then loads
> huge_zero_folio, ordered only by a control dependency. A reader can see
> the flag set by another thread of the same mm and still load NULL; the
> fault then falls back to a normal page. Add mm_flags_test_acquire() and
> use it for this test; it pairs with the full barrier of
> mm_flags_test_and_set().
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: thp-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/huge_memory: order the MMF_HUGE_ZERO_FOLIO test before the huge_zero_folio load
      https://git.kernel.org/mm/core/c/327ba3cb

-- 
Cheers,

David


