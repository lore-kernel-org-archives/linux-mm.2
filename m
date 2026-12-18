Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7A2FE606A32F
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 08:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvK9NQo4
Received: by kanga.kvack.org (Postfix)
	id 5752D6B05B4; Fri, 18 Dec 2026 03:54:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 54C6C6B05B5; Fri, 18 Dec 2026 03:54:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 462FE6B05B6; Fri, 18 Dec 2026 03:54:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 137386B05B4
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 03:54:14 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 71B431406AE
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:54:13 +0000 (UTC)
X-FDA: 85556491986.26.CCC0C87
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9000614000F
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 08:54:11 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BvK9NQo4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797584051;
	b=YRuTrUVeUqiErqhoFhV2IuTX5IhkR7K5uWLA8BusWhtlp4dGblN8ekjljfG7HWaoh5Mc4s
	AtnQkscgqV1Z+HOlkt610BXpV43BqINDMxUw6SAGH5Evi3GQytZ/z8cXyAG27DzEvCzCma
	8f0nYHfjCdYHGAf3HR+6VULPgSOCQ88=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797584051;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UvFKf5e35M68Uch65nVrjdWQmNe9uI7d+eLmPCqrKDM=;
	b=dsk+Lxgqgm6Xrq7cT20gOHFaoO8LwUlf/sA/4+BPEs70BB8jIrufOw1N5WGiQpzLHspb90
	XblD8F/qwoqfZrNCgXikvCAA6doOf+DdmXYstu7pRkBJwU6BbZhvs7gR74YtFcuqy3QjWv
	i15iUocsYOXTFv8IFfOiRFChQx70lnE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=BvK9NQo4;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8C41040323;
	Fri, 18 Dec 2026 08:54:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 967A21F000D9;
	Fri, 18 Dec 2026 08:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797584050;
	bh=UvFKf5e35M68Uch65nVrjdWQmNe9uI7d+eLmPCqrKDM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=BvK9NQo40tPIU37rguJeD3T7Ep4OhlJv/IlvwgFRNw/ObIxuhIdumc79CIW7HCtw9
	 lc4WFC4HCk+QnJZEEBLFQdu3wYLga3qpkecKBZDl0czMTmNuVaGV+QJApG/x5FKHCA
	 +SOSGw/7oM6MfWacwr9qVHZgYUreylsLB4zsWIJeljov2kqln4hcpkZWOzYXdfGLl2
	 iJdeJTXHwpzlw9r/5Zg/Kb7TabBiSiZpXg3dcAg/RV9k0vK8rs8F02WlRIsZV+2hj3
	 AveUo22BBzgxWpKhhsYNc3B93ymgmmReHLz/SjvVLtstQX7cI4C36r98Q2vMBZMqEt
	 VPllEiAdw9eFA==
Message-ID: <96291f8d-8026-4e62-9dbf-c5d69193e34c@kernel.org>
Date: Fri, 18 Dec 2026 09:54:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] oom: oom patches will be routed through a git tree
To: Michal Hocko <mhocko@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, linux-mm@kvack.org,
 LKML <linux-kernel@vger.kernel.org>, Michal Hocko <mhocko@suse.com>
References: <20261217153404.454039-1-mhocko@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261217153404.454039-1-mhocko@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9000614000F
X-Stat-Signature: 7uwsauurrxj3hqc1wnsoycowsnwjen4m
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797584051-711292
X-HE-Meta: U2FsdGVkX19dL0as2Vl331czu5RIo9ZyhxkitMwfGmcs2OvPqElw5eFoSDAE7Snhnp9CYz0jatU8a8QmgneMpGxURyxN61cFWhoWiRz5x0z0IB1Hdr+pA5EmxE5zxOarS/swvadTNdJhp9Er2/bjyTZN8L+8K3W0o8mwd4TmsMcC6twMtBjRUs/pXnGlfIi2ijZI6fU3aXjg1OR0n+hhj/CgAWbIYsGk0UcxPH4Id43KnE0rGZW1zgK8/Wtv0gkQpJ/9OoaQ4vlYZfbCdE9DQH6uDBPQP7GbgIG1/QkOM7pig/RTTwbpn17/zDe4N53f9GxVrewRYj2NQ2deqNhzmg7KnpSvtuKhGNTMrc8HtB74pbQyu48ZXQnLXGe7xXmAAZmKabHbwsKk4tsH2wMDeZ57AFw9S1q3qwB3/ix3XMe08WGjHyv2zmVMFhUtiabjlhInGDnF01wZkpyGzQlLVdXe1wx5MlRgKnhLoaUSeihgi/+3dmjEV7Zymqm9E2g1HWv9HM07ZekhAsWA23eb78c3ejWzEO+HAJTNVYll5VIGwulwvSyQxkrnYgQEwE885UyFbSZyiR/fyGHN966UFocFXEUnw2+REFyGqqpYRI6SVTP023Ol2vx2av3z/z3ovJTlNDI4J4LfQWryV/hdy5725P4mLFBrkmTU2gRNgSYacsDWrPN+xx9OYLtJVGDKDk5KfmH1B2vaHXXhJkmhwCcuFZUjHHH77mgRviiCt7YdSImjcY9vi/wEtm5xnV6o86pTlVNyG1VHzwU0j/qgZ4TUxFhLKkv1UVxBYrg3NK6ZVmiqyW3ADL87YY2Hl5TAR98rMfTxsPCTX4sp4MTrL0CYVmyGXGX5Jl/qjxnV6+AlDETTDZV2Aq48n0mmmac7knhk7CIJa17s2ymgmtiY+0/D1g71dUZ2/o8ZOA/zD1cj/rTmy+HLD3oMsRaHouisMegfJl0Ots5+/wFcVSP
 mw5Yer37
 Oxuz8ac5fjJA9TrODIGKSZrgyfRhmcoCecEn1eJ4AfXQbEt+K24NhXbu/2zo9QBbFzSjtrEEQCDiQ2iWHrmM/DF1gYHhZKndZsTKnVnLimf6GFqu8nNOfMsJqLaGvi0q1twW8hAnILEO0q/ToUHzQVepbUwCgOpaeg83dyfa+HOzpBPKzxYAfjImrXNEDZ8/r8dTpF51SXHqwsFmBp9Ll7Nt0yTXB+8hloJ/METKdWMR3VETg6q3mEQgUNogwsTHByUECegi4WywufbMNwxv1wLcpeWk5GGdCKScFNPpsCMzxBHZQduws/mgwVfRbGIXYZqLPTCNV4nksXJVgUX79Gm415hyHyXlAmM4jvxhA5B4sm44O+ZJLb4Z0827kFIOjWxUHFJBPPHq1HT/XJ+absKteYLMS7ful6CuLcmOh67ye1dT61D6UCzDrJMOPeQpGR/qIkG2W39eetd8L480fX/VGIy+DJlev1+U10pgYkRMLcEJpiXbnsRT1CRtABQUPTYh6Hj+3PvJx+t9rw0sN6RcHmqdOebqwH7EF7q6aOaMvkDCWclltrqknDDDjN2sH+NYPt/wlHgS83FUzk8bQR1zWfg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 16:34, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> related changes (those that are covered by "MEMORY MANAGEMENT - OOM KILLER"
> entries) are maintained through a dedicated git branch in the memch git
> tree (git://git.kernel.org/pub/scm/linux/kernel/git/mm/memcg.git oom/for-next)
> PRs will then be routed through David's mm tree.
> 
> There are not that many changes to warrant a dedicated tree so this will
> piggy back on the memcg tree I have access to already.
> 
> This is effective since 7.4 release cycle concludes.
> 
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

