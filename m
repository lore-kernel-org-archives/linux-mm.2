Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5F50606A686
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 09:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mW8cZf0B
Received: by kanga.kvack.org (Postfix)
	id B82606B05B8; Mon,  7 Dec 2026 04:33:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B32FB6B05B9; Mon,  7 Dec 2026 04:33:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FBA26B05BD; Mon,  7 Dec 2026 04:33:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 73D536B05B8
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 04:33:40 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1542A1A0890
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:33:40 +0000 (UTC)
X-FDA: 85516674600.17.33A5F18
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 6BEB71C0002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 09:33:38 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mW8cZf0B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of da.gomez@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=da.gomez@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796636018;
	b=6AVb8w6ObFWCwfSzONq9CkgrKZ7UEFfqtTs1QTcvShQGjQFHCFUfEsMTlSxTYyBn29hkOP
	4/B842J4JkJ6AlsPgVYf0k+PYBi4XGzgynUZ02QRncNVJwHeykrvXrYehK5d3j3IJlZ8qc
	63gOY9djJjsn96rWR9UuqYXY+kmQJ9Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796636018;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9H01l2ttNkQJfRYG9AffUoX2wSkJBjOH3QPZebmUAII=;
	b=sKS11LN4DLaSo8pd72rbvZcdCQBi9028T2YqQ6IxVPj3Z6CbvcKZlr/mp9amJDjy8+I91x
	TjbV5zlPTHoNhnNZzOA+37RVm7Osz3mQDv4VhJvQoOZiWCTT6spf5hO4f82/VS+IZqOC7/
	FlFGQyQEhB1OJrGd7JSvI2cqPtTxdFA=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mW8cZf0B;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of da.gomez@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=da.gomez@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ED6DC61EE9;
	Mon,  7 Dec 2026 09:33:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57A491F00A17;
	Mon,  7 Dec 2026 09:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796636017;
	bh=9H01l2ttNkQJfRYG9AffUoX2wSkJBjOH3QPZebmUAII=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mW8cZf0Bx1w8TkTVRTgCbrY9ropw2ap+nKVStSlTbTyTK16NP3ohZWxMuFgwkXptA
	 SsWbubpMVkJLmM9flcUzZ1EQKEOm1iaTH/pKpoFjXu2Dzchx2H6UHw1pnuMchvLxCs
	 Hl33d2t8kubTXdCEdRGiRHD2yVmqXb0O0Q5Z/osj8VQnoMSQ0riplF93tHntATGM/f
	 /j8ggdx5yM27Wo2Rlp5WSK2CdrAH+vWSIcyPzvMejrSzCXVU3Qgq4LLCVitahCeHXV
	 UhBxfqGeBHJcN0yODn6KTXc/ljyFfdvKKPOSLE+VWIn8tL5W9JAAcLs4NUPJ3EXjtF
	 IptKfuEXs3pTw==
Message-ID: <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
Date: Mon, 7 Dec 2026 10:33:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Miguel Ojeda <ojeda@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Julia Lawall <Julia.Lawall@inria.fr>,
 Corinn Tiffany <corinn.tiffany@inria.fr>,
 "Liam R. Howlett" <liam@infradead.org>, Philipp Stanner
 <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
 Samsung GOST <gost.dev@samsung.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>
References: <20261112185748.8877-1-da.gomez@kernel.org>
Content-Language: en-US
From: Daniel Gomez <da.gomez@kernel.org>
In-Reply-To: <20261112185748.8877-1-da.gomez@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6BEB71C0002
X-Stat-Signature: d4e3gpbx9q65knfwsnao1yuqraju5z5q
X-Spam-Status: No, score=-28.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796636018-52878
X-HE-Meta: U2FsdGVkX18L4DT2sjF+zp6vaygI1Kjs0z2aP9V1VSboCzH6flhmWJPOaq+YX5DOGyRXguUnTIihZ/Y47m+CoddeFg65M0ioJwUnrRjQN24QQqbo8BOlS+IUfUAcaF5YRkuaAF5p3jMDMHWO6Bidjx7XaP+4vU2Izfgy065jrRY5FLpZBIYoUDGLeN6C6DkHXNlsGW8Kx8JDZL61A5yPiExHUgKaDSEjCSWbyx6SUac6chNnHPeH3C6oUGBB1RqwGs2hXw4nTPRPvYPsJhpcosmP1R8BeXexVta4X9HY3avZVA2Lns10o7I+xH/Sy9xMGbRuWaXDbjadmC4lO4QhDIqhPPp1r8T+WO98nVYagCAVUfmkZ9y62/5jnLWqFUPcMRDavf6ju9Z4tGRMecxJ3gSMApV8k0NrnFZdAbfRJH1cZRPUK0SKTPOLhFlI/TO2i43SO6JQkVfemz28vXBz4JvTQDWXeD2sj4jgRENrSEDtIHehvea8OLsnKz28AYrSJbH2oA3uzmLihunfFM9EZtLnM6hwv1eIUt5m5b0R8w81M9Q9OHQXRoI/AMaP5QqXjAyE4P5H7T1NNw1sh8eTxb+UISrrOF2d9Ri9FbzNnJIr4bPInHro+J1jZGeYqTe/2LmhrXBSJCFxvqj4U6kkyEE+Nxga5THOVlotZXcXW+uffcsbETB9yX4vV7HjIomXzTM39K7PFRNo3aICAapiZlJE5kJrI+i0DNd5IqUSiBOvFTiQyewlg2789dMli46VcB0v1W+JlqcrmKDrwzaoBavGZOlMgswm0LEVAy379H7psyJtzxOR6FdQ12Q8Hzd9iRaB9BUlE+lqrJhZWwbJXiGUWz/9w/pemiSsTKk2s1dDkl/f9OhHkhkeK+1tQdV2LMvtehx2wSZ5GsGbvL6b2Zmzb3vXcpJwf2R+ZpJ+KaCA8YRE/mCUbZA7r6ZxI94qLi3uxaXHyooR4SqsGVu
 QDBx4miI
 8yvmAzY0LH1/gF2jxPnUoLJJjHTasGmZ+yM+yckes/CAfr2IzdadUE6aSGZ/bpG1UBEfevIyKeb2Y62OImCb82uBQACibJoJu5aOwPXoe6fUMaGa35Yl1E4Xv8F7Cl7qn6cZNDEZzWTHXy7PUmavagQ+LgvIFTU4FPlJVB9JYSHycJgnu45phVoYV2l3ftyyJ+wW6D/6pmbtQGlcclXN7xyGcX3hAauspGgAsmPyxlZeSDVRaSeGjOP0ktk+7eYlaRWz0DGBTPSNX954d8OVtCWFxQv6gvEvL/fAAXEZufIs3KPcRJruMOdg0agHY3T0Ny1BkvR4CTHF0jOaC9VDilOyyW4MB7rO6DfFSoITLsyzJWC0cCTQtss9e0KIpLN68IYrNFXm8FWiCqbqGyCbS9Hw5bFnFa6F0vxDKCaCzoII+RKyjiJivTbBbD/LgE4jbA1zz4duT8gDBPtVeKlnfLaxsNs1n1Z+crvj+rD5cid8fqy67LcKgFsScIpfpYiBzCYZAwL9vRQYNpNW7pkjTjo3CwWBei3AWtJ65MQZGuDFai+lurNDFM9KoEUWrX7dCXjw1IUaitSfFAV3wdMvSAxNR5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 19.57, Daniel Gomez wrote:
> Hi Matthew,
> 
> As mentioned in [1], this replaces the earlier v7.4 PULL, which missed
> the merge window. This PR is rebased onto v7.4-rc2 (no changes), for the
> next merge window (v7.5). It has been in linux-next since next-20261102.
> 
> Could you let me know by v7.4-rc5 whether you can pick it up?
> 
> [1] https://lore.kernel.org/all/20261030101626.0-da.gomez@kernel.org/
> 
> Thanks
> 
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:
> 
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
> 
> are available in the Git repository at:
> 
>   git://git.kernel.org/pub/scm/linux/kernel/git/da.gomez/linux.git tags/rxarray-v7.5
> 
> for you to fetch changes up to 29f1617aa1dbd0803736403cd63c4965873fa621:
> 
>   rust: rxarray: add rust xarray support (2026-11-12 10:14:36 +0100)
> 
> ----------------------------------------------------------------
> Rust XArray for v7.5
> 
> Add a Rust implementation of the XArray (rust/kernel/rxarray.rs),
> introduced as an experimental Rust reference implementation [1] of
> lib/xarray.c, as discussed at LPC26 [2]. This lets Rust users, such as
> the null block driver and possibly Tyr (under evaluation), experiment
> with and evaluate both implementations.
> 
> The goal is to evaluate whether Rust helps with the most common class of
> XArray bugs, misuse of the API by its callers, such as the long-dormant
> page cache corruption that almost blocked the LBS work [3]. The RFC v1
> cover letter has the full motivation, benchmark baseline and
> roadmap [4].
> 
> This initial version supports store, load, load_mut and erase. It has
> been tested with the included KUnit tests and doctests on v7.4-rc2, and
> has been in linux-next since next-20261102.
> 
> Outside of rust/kernel/rxarray.rs, this touches:
>  - MAINTAINERS: new XARRAY [RUST] entry, maintained by Daniel Gomez and
>    Matthew Wilcox, with Andreas Hindborg as reviewer.
>  - lib/Kconfig: new XARRAY_RUST option.
>  - rust/kernel/lib.rs: register the rxarray module.
> The C XArray implementation is unchanged.
> 
> Link: https://rust-for-linux.com/rust-reference-drivers/ [1]
> Link: https://lore.kernel.org/all/20261009212431.0-da.gomez@kernel.org/ [2]
> Link: https://lore.kernel.org/all/A5A976CB-DB57-4513-A700-656580488AB6@flyingcircus.io/ [3]
> Link: https://lore.kernel.org/all/20260923-rxarray-next-v1-0-92eedf185649@samsung.com/ [4]
> 
> Signed-off-by: Daniel Gomez <da.gomez@samsung.com>
> 
> ----------------------------------------------------------------
> Daniel Gomez (1):
>       rust: rxarray: add rust xarray support
> 
>  MAINTAINERS            |   12 +
>  lib/Kconfig            |   11 +
>  rust/kernel/lib.rs     |    2 +
>  rust/kernel/rxarray.rs | 1407 ++++++++++++++++++++++++++++++++++++++++++++++++
>  4 files changed, 1432 insertions(+)
>  create mode 100644 rust/kernel/rxarray.rs

Hi Miguel,

Would you mind picking this up for the next merge window? It has been in
next for over a month with just minor conflicts with other trees.

