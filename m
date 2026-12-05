Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 62570606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EKNOQp9l
Received: by kanga.kvack.org (Postfix)
	id 7AD106B05BC; Fri,  4 Dec 2026 23:02:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 786286B05BE; Fri,  4 Dec 2026 23:02:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 69AB66B05BF; Fri,  4 Dec 2026 23:02:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 40FEC6B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:02:08 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C9C28A80D3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:07 +0000 (UTC)
X-FDA: 85508581494.26.CA176C1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 388DF2000A
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:02:06 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=EKNOQp9l;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443326;
	b=OSFzWxPbwWr3+jUTXiCfors0cZSiEWxfe34HlmbE7QL+jLSSDhcB1TcCWBcQdUWpqQPz59
	wd3yDLAAv1aBHZUY8qMOxTvAIDqwFOoUNYa83NbJnYFrnWtdm1vuEOUQj8OUnFtm4wbiud
	Z2o94QgyTvccqTnb2Mf53epDRGBFQgw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443326;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=iVX/rvpone5agAau8E3+l8I3bJ9Z9ZdIz/ukPHKsTEE=;
	b=zaFe+ygzfJAEcJM1haaQ6WoZbk+a2T5pqIvln7oTk+Y7UA1wEN/zFvX+ZZPR8tAMDf2/Cs
	RloEVG28KfQfM7e5o4yMY92AIhuAED1vuVppsTbmB2X1zJnLUnuPRakmsZHEp65irIqwkv
	2Ji2cc4MWD8UEftGYXSU+a5cbUfji1g=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=EKNOQp9l;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B7EBC615E7;
	Sat,  5 Dec 2026 04:02:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC371F00A07;
	Sat,  5 Dec 2026 04:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443325;
	bh=iVX/rvpone5agAau8E3+l8I3bJ9Z9ZdIz/ukPHKsTEE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=EKNOQp9lzZh6vGPRANSChvaJwsYqWoJRI6M56nnP7oCoypG7XCahZKB3MPGIm9Ayt
	 B/eqcRgh0omORDE0seSsFirly53FSyjkZvyL/Wmrrg58Vx2Itmwd8X/3SP99kwierA
	 dt3/NOKLlb8dfqVpQTD6jNBhjKEeeKEjG+7eYFEnr8yw5SrVV8BFSOq4nNPr2FIYqs
	 eiwKcIVJflY8JAc0Zh/6O0GSkUe6SZw6MRvnJk1T701m3cDN3USGlfYeptDZDwVt7n
	 lf7reTp9aVpIMDm9O5wRPgUgec9kC3804dYX4TZyjWCd1eEphTxwiIQRWoBrBRCKIg
	 dzA8IC6ItVNDg==
Content-Type: multipart/mixed; boundary="===============1727597489792195120=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <365dd57788b38361b492e0624f72521096a60f3bdd5c55e7d375649d6bac7160@mail.kernel.org>
In-Reply-To: <20261205032633.1702772-2-jarkko@kernel.org>
References: <20261205032633.1702772-2-jarkko@kernel.org>
Subject: Re: [RFC PATCH v10 01/28] userns: Factor out idmap validation and commit helpers
From: bot+bpf-ci@kernel.org
To: jarkko@kernel.org,fsdevel@vger.kernel.org
Cc: jarkko@kernel.org, bpf@vger.kernel.org,
	containers@lists.linux.dev, linux-api@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org, linux-security-module@vger.kernel.org,
	aleksa@amutable.com, alex@amutable.com, viro@zeniv.linux.org.uk,
	ast@kernel.org, akpm@linux-foundation.org, andrii@kernel.org,
	luto@amacapital.net, arnd@arndb.de, baolin.wang@linux.alibaba.com,
	bsegall@google.com, brauner@kernel.org, daniel@iogearbox.net,
	david@kernel.org, dhowells@redhat.com, dwmw2@infradead.org,
	dave@stgolabs.net, dietmar.eggemann@arm.com, eddyz87@gmail.com,
	emil@etsalapatis.com, ebiggers@kernel.org,
	georgia.garcia@canonical.com, giuseppe@scrivano.org,
	gnoack@google.com, hughd@google.com, ihor.solodrai@linux.dev,
	mingo@redhat.com, jmorris@namei.org, jack@suse.cz, jgg@nvidia.com,
	jlayton@kernel.org, jolsa@kernel.org, john.johansen@canonical.com,
	corbet@lwn.net, josef@toxicpand.kvack.org, a.com@kvack.org,
	juri.lelli@redhat.com, kees@kernel.org, kprateek.nayak@amd.com,
	kpsingh@kernel.org, memxor@gmail.com, lennart@poettering.net,
	liam@infradead.org, manfred@colorfullife.com, martin.lau@linux.dev,
	matt@bobrowski.net, mgorman@suse.de, mhocko@suse.com,
	mic@digikod.net, rppt@kernel.org, neal@gompa.dev, oleg@redhat.com,
	paul@paul-moore.com, ptikhomirov@virtuozzo.com, peterz@infradead.org,
	rdunlap@infradead.org, serge@hallyn.com, sergeh@kernel.org,
	skhan@linuxfoundation.org, song@kernel.org,
	stephen.smalley.work@gmail.com, rostedt@goodmis.org,
	vschneid@redhat.com, vincent.guittot@linaro.org,
	yonghong.song@linux.dev, zygmunt.krynicki@canonical.com,
	ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
	martin.lau@kernel.org, eddyz87@gmail.com, yonghong.song@linux.dev,
	mason@kernel.org, ihor.solodrai@linux.dev
Date: Sat,  5 Dec 2026 04:01:58 +0000 (UTC)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 388DF2000A
X-Rspam-User:
X-Stat-Signature: 5p4xbfqn5ojz3r6okmn4qari7qy68wab
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796443326-354467
X-HE-Meta: U2FsdGVkX18PNA1uXeNJw5T4Pr0Ild8akpPtwiVf5K+6Y1cDi8iKj55plJxoAOU4VX2xQFT45UZdQkgej77wW/u/4VsUrlPbBNfbd4KSUC/6Vy1z+Kjhtuu6M69K9ofJGy8FnbEuI+Tg+JG/aA7EM+N230/xe0TtWtKwQfdkPQnAa2pL5iVLy2M9XNv0TETy8CIyhsLfam76w2VWP2g+DQRlspgN+ELvKSPE94egt4vamP3tI11CJJVaU6cpUaGos9X4ajkSX3oPXF82A6oPuLuWmWorVpT/TcEWUsTY4XGbbITm/w5boXppszawQE3P7nq+WUSM9OaamXMTauOnhgh8y/PQRZcrduC7VdiAogtV4eNDEPWaHInQAksbqqN9+CcCUrs3R1+oOB5eY3pxH4OOwRmIVTnbf2rPXgXAs1U/8Hh5ouoGk6V6BkDUU8I0xFM4B1cB3OKNYs8MmT5jalFVGOt4XZAdXvQfQrsP8BqbynWyqylgkGVvUjbjgwxqMxUPxJzK/ljhtbjSkTW5X69xm4KsN0zSPFkPOt3Atjguqfn+4UCGSC4nmPkPWFQlENZjHrZjdPnwGSPU3w0zk96grsaKj8CZZW1bq4p4Wyl1b6+BqPson5G3pUtusSFJ2r3amOU6aZNMBrFRcZSMpOTNzMmUnbwgdMFwbphwvciwYUWqdHDEEA1TdnOpE4dgYETQ8H11VLuJwmFSI49niGyMC3ciSg0O7Na/3lNKSdwXdBz1yqEyaYOtdAIL/sNmyNXhd8B53nNM7ujp7tscqsV7ZqQDpMhBBR5rmbOo77YtBs//kiPhEznW+scANhuFSfI6/rhcaufgTdYFON0lkM3ZWC3bO3ccCfHX2rd6TvJlABy3ySLh5r/qPFx8Ak0APqXSzCgm0DKNCKyxB4r0492h5dbpPJjuFbHYUWX/muJP/A8dieWzAMmYGyKeOJhndgDrij0Gl6DLL9bx95I
 Z5Yi7ujP
 40Z05CNTEtRYkrGhJEuEhCiKaDMyFzyJ3uXTfA6oY9BRzs+349NLeAH7QKvTU3BhJm0Kc1UaWNfV0h+9dfVeOpNR8Kj+4BjNrtGPl026TvtbSFggtlf5m8NTUz5WXAWNPqaRkfhUsuhfw1IJU/HabY5cYEWxs+fJO5HHVOysdxR6HWeQoi84zciWVU3WXHBuxGJAHUj3VTjOEVUxthI/Xma+bvjrg3p/fuehWfE7nfLK3vzBr8bB6Ix+XR37WMrB8B9xC3IGZe+CBzI17izBTj/VyAt3zzYKjArA6J3zc9nQzGi2xex4bXr2YrPJddMTqhb64majVNJiFOermO3ejr7kBQG24kmmeUtuT2HUYCeuBs9N1iLmCp0zOP+L7jTIheOg7AiL+AP+MUUyZ1ONmgzeswPuRVPU+SVFyKB9+2AOQCAC4zQApg9LsxOf9V2KzoTdkyH7VaC1eCiMaLTZWVCSNYvxIbTRXNzKGx9mKNCnJ9+LS5jPgOW2aOpVa/Wvvt+AbT/CnBuzZUEaQ9UGub7GdDBcwTZ9sTInzOJ+eoGxEL5ca/Z+1eKT8ToXoWA0KKii3hMDAaogrwN1qfc+eywoqLuKY7BbpOfGthtb/AzT0klVZNi6cxvHxEcLW9dhwxjFHgAYLOQLPqbVmxd36qS7fhOx0yMexPycw3CAWSsvvqgGhXzDqs7U7w3ONHtUAPOAX8ysWlAOj88daaRXRwg7HWQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1727597489792195120==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> userns: Factor out idmap validation and commit helpers

TL;DR: Commit message only: it claims "no functional change", but the
extent-limit check and the map_write() error-path cleanup were rewritten. It
asks the author to say so and explain why they are equivalent.

>     userns: Factor out idmap validation and commit helpers
>
>     map_write() and its permission helpers validate extent ranges, check
>     root and unprivileged self-mappings, translate parent ID ranges, sort
>     extents, and install the resulting map inline for procfs text writes,
>     preventing non-procfs callers from reusing the same validation and
>     commit path.
>
>     Extract idmap_maps_root(), unpriv_idmap_permitted(),
>     validate_and_insert_extent(), free_new_idmap(), resolve_new_idmap(), and
>     commit_new_idmap() with no functional change.
>
>     Signed-off-by: Jarkko Sakkinen <jarkko@kernel.org>

This isn't a bug, but the changelog says "no functional change" while two
spots are rewritten rather than moved.

The extent-limit check went from:

    (new_map.nr_extents + 1) == UID_GID_MAP_MAX_EXTENTS && (next_line != NULL)

to:

    new_map->nr_extents >= UID_GID_MAP_MAX_EXTENTS

so it no longer depends on next_line.  The error path in map_write() also
no longer resets map->forward, map->reverse and map->nr_extents.

Could the changelog say briefly that these two were changed, and why each
is equivalent to the old code?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47474652355
--===============1727597489792195120==--

