Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15B8F606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gQoHcibD
Received: by kanga.kvack.org (Postfix)
	id 376DF6B05BA; Mon,  7 Dec 2026 00:18:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 34EC96B05BB; Mon,  7 Dec 2026 00:18:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2657E6B05BC; Mon,  7 Dec 2026 00:18:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AF55A6B05BA
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:18:05 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 52AB21C4339
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:05 +0000 (UTC)
X-FDA: 85516030530.06.767E924
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id A8458C000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:18:03 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=gQoHcibD;
	spf=pass (imf10.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796620683;
	b=2fdVi6bxtmN+m9Da4ooaPwl89vGe+GZwrk+cTTy6bdm3YTqFFhl+QoGqG6vbgFtOZzlx2l
	64WwJzSI0cMArTdZ3vRc+5ysBPRTK/RlSmjCwU8v/yrU4nk7RafsGOm3Ce2PxSspTMGCi5
	vcIy5tFvhMqYBY5PXN8JiJjmIqzyQGo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796620683;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3KdkUN2zJbxTaW6rbtBJLlQL0sAfPFQyghJ0o5ISTQA=;
	b=zzQL1N2Ih2CyehkR8eVLnDkqE5P66MeEYe9Jsjiw0UNZU4/6lHy6TnMw/pa+WtwQn2XFgw
	9RsihjMZaX7ti+QQm1sNZ8q1DE/Sb2r1gXulPMhxlUn3XX2zbvZsM3DO4xjrlV9geXwxMl
	MfQIwoJL4nFSJrbkDkoFN8yTXX0oA3g=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=fail ("headers rsa verify failed") header.d=kernel.org header.s=k20260515 header.b=gQoHcibD;
	spf=pass (imf10.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C23F440971;
	Mon,  7 Dec 2026 05:18:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B5B61F00936;
	Mon,  7 Dec 2026 05:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796620682;
	bh=3KdkUN2zJbxTaW6rbtBJLlQL0sAfPFQyghJ0o5ISTQA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=gQoHcibDmw9/Uu/MjLZzAebtMXjY+tZg0eOS3TYjGgzBSmEiLDvAWKPffVl+xVMGj
	 tRdDfqv7ZLXYRmB210sbxAebo6MrhLG+2DX5otJjNyFuGG8uozJBQtQZ/2ybQaFzr4
	 8EkoTYkaOgNkcx7onod35fTaQp69v/RWIO4FJjzxX1rycD3LNp5nwv2Lvbk+YZ8uke
	 w6nR0fk5XfF326ot3m2e0le5CkQTYut0GY0J48bZZ2hD69nmAViLCEOTYfxl+rrnnQ
	 0T9mWqDrTY5PPyDBOzkodMDrLZyPLr3wm2gaBR9T2tGF4U9x6CGyvGEIr+2kFFxDuY
	 TCxhEOGRoGClQ==
Content-Type: multipart/mixed; boundary="===============5393215356600293246=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <415f6719f82fe8ce8daa1cc08ba28350d375c540b51270424a7b5cb18e3f4563@mail.kernel.org>
In-Reply-To: <20261207044042.3902629-2-jarkko@kernel.org>
References: <20261207044042.3902629-2-jarkko@kernel.org>
Subject: Re: [RFC PATCH v11 01/29] userns: Factor out idmap validation and commit helpers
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
Date: Mon,  7 Dec 2026 05:17:56 +0000 (UTC)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A8458C000D
X-Rspam-User:
X-Stat-Signature: nuqc6bhk4uzsqa7mprp65q58qseom7dq
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796620683-971464
X-HE-Meta: U2FsdGVkX182GkzOFUe3IY4o6U8svQKfB9C74MyRAxT8L58osJFJGKrJOWTnNC5se2whdm3p583Ho3uoQC6gw4BF/7H0wJKZnFW0P+yxHCfSAafsUXZOPCBIU7pQ6sPkz9Ab4DcFkDb4qO5NaMuloX7Uv0sYQeVPEh2O1lOdSv22JBQO1LAm8sp0xW+ux+94U99sUBkMTZPrVg2JwejjwJu771EFtypnVFi0PF1pz6g/oM/SVhlI7N+5U7DGhU/qLwtKe9Xa2fuurvT/NI6RP/7TowZ67sK635xcBlYhAPEkNrP8b8TFrVUnStakxDVqOMFG4Hp7Ar34/jOuIrMnk/yCdlC2y9ACIafxmhe1xlCOuaiglw8yPyY3YaTpIwzJPUCvFC3mku5OrRxeKx+osTnt/6yPRFSqi9s4XZvhdDtajfuyfUAy3evC1Dw9rSvbpH3SdC0A+ML7k6saKakF/65IDgtqpC0UO1b/6s/kVc5yxwlKvolpRGw5alzAb39XaFLrGIPfXdUTbbTYr1fDtgUyp8S+UsXbiXHkEMrkCISFfNmkxJ4bZb3ytQqKDhNkAC8SCMh/45b0J7K22nw8EDZ/C2Bcmfw2nKkbrOfdQcf9zbNivM7FnfpljU/2yukSFRK0BnQ/Ep+QfR7sUmvz/OV0psytM0VSktTBPvDBR+pciL/Y9/w5IAmcZIQhYSQwgITShRcZu6HVr1nx//NiLD9WPeCLCZl3QZ1jLyF1HhSyM+0rHHoz1B16HSLhjqZA8ZT02VUpAWI5OiQszT0NUhKWHjb+JXeTrSNv1LrREgAidHYgi6wcYirYN0oUNn+9n7cK7BvXbAxREkE2wj1g2upAt5k+wVitnimfeVhJoXFF8mVA+izoRmsQFxs+BrZeSVk/qtIBdoRYs5X/V0mBvbXpKCIGDEcMFfzyPuMqdHn1PnJmiAkdhWHvzhQ9+pLmhtBJ/FAdSM+fbb6yvh6
 7YI2TCtA
 fN7tfoTr6UgKxKt231Po+mPsoXN4c/J+XYxxrvzck2ghGi+DBAyGbkq5ODRtUxrgZanu2dtbt1s8pYlvO0lBcg4voiG8QHDv1en0nq6rA+jlD+8wJK8SDch4t+rfONYKJyGs+t4rs4j+BYezgjVBx/cRoHxFnyMctjCADPN/Col9vyl6wy84x42XpCfyelApS2XfdhJRjYqmMzD8jFfzRj4uTSrcsF28UZ+jjF2Ngk+8/KVPSG1QF6HTO1j2VRv076mKl4g+WNKuZJwnQfp8dKsRgbTOJIdsy6vfds1+vcdPMJ2n3OlkhELrk+GDY+1xcLOPw57+CWyP1/K0oJC4brW4W7zGyYFOXHTpIXOu7BHsNWnCIJeP7eC08C0+5Yb+pI+d71zHDSkdI+9kfBO0NVCowNIwRGCrGbgmMOLBIkz4Jll35h/MOOa2XjXsZ5TRONNzvr2UunaadrBTxNixZ9N/tubjq1DerEU4UeaOh94m05HtlseI/S9q3HmNh7wz6RwcXOLgQ3U6MFb7unuHwcX3JZ2lGjOo9bfLlKMJUNubhrVFIm/xHXZ1rCXl+RXon/AghpbM+ignlWKIj39+/4o+obZYuqPkKQbHM9vBJTx4w8yksfRpGPgyHkYgqDmECfbkGmXJXTKD+xNq45HSIVMVI5ptr4jTuTA/Ja1kzhp+GmBQ0DsnNqbUgCExw5db2BsR/
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5393215356600293246==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> userns: Factor out idmap validation and commit helpers

TL;DR: Nit only: the smp_wmb() comment in commit_new_idmap() omits
copy_mnt_idmap() as a lockless reader that pairs with it. Not a bug; list it
or describe the protocol.

> diff --git a/kernel/user_namespace.c b/kernel/user_namespace.c
> --- a/kernel/user_namespace.c
> +++ b/kernel/user_namespace.c

[ ... ]

> +static void commit_new_idmap(struct uid_gid_map *map,
> +			     struct uid_gid_map *new_map)
> +{
> +	if (new_map->nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS) {
> +		memcpy(map->extent, new_map->extent,
> +		       new_map->nr_extents * sizeof(new_map->extent[0]));
> +	} else {
> +		map->forward = new_map->forward;
> +		map->reverse = new_map->reverse;
> +	}
> +	/*
> +	 * Pairs with smp_rmb() in map_id_range_down(), map_id_range_up(),
> +	 * and m_start().
> +	 */
> +	smp_wmb();
> +	map->nr_extents = new_map->nr_extents;

This isn't a bug, but the list of readers in this comment looks incomplete.

copy_mnt_idmap() in fs/mnt_idmapping.c also reads the published map locklessly
and pairs with this smp_wmb():

    u32 nr_extents = READ_ONCE(map_from->nr_extents);
    /* Pairs with smp_wmb() when writing the idmapping. */
    smp_rmb();

Could copy_mnt_idmap() be added to the list, or could the comment describe
the protocol instead (extents and pointers are published before nr_extents)?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47752458542
--===============5393215356600293246==--

