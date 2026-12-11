Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 29A34606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 11:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SOEM1/8T
Received: by kanga.kvack.org (Postfix)
	id 478EF6B06E2; Fri, 11 Dec 2026 06:53:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 429876B06E3; Fri, 11 Dec 2026 06:53:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 317F26B06E4; Fri, 11 Dec 2026 06:53:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0E4A86B06E2
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 06:53:19 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A58881209EB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:53:17 +0000 (UTC)
X-FDA: 85531541634.11.A41BA99
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 03C20160006
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:53:15 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SOEM1/8T";
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796989996;
	b=uNT1muR1bR4F30QttX7dEPVuNGU5lUpYfRp3gE51u2t7UeMF/JsWnLQvLcVFzbsVOwNqFI
	TjecVRB+UMmJods/y2mcLot8u8kbqxWQK/lhPzARh9USpIaw9hcfV/BR6nhA9F1fqGxGC+
	TknRfrsC/5h0AUKw0os1q0rp/rhYu/Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796989996;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Pdy+2b4yREQqoRLiaMQfX9J9kZVNPoBPJZpGhUJE2mg=;
	b=vDqpTe/Kq3QHdJI3XUSIINgxQuvYRNVAMsluJDZxwVtIQx9xvJ+/J7wDm8neG7dHFRzfpN
	YCpIrYnlN/+48IkIfXHuKItLrNpRyC1XDmIUSCrmV6V7TidcGoDJ9ZCBVi6lkdvGmGp89r
	Ov0CbZ27oPQ0QJ/OoxU0jaTQ63Hvel0=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="SOEM1/8T";
	spf=pass (imf08.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 306B1458D2;
	Fri, 11 Dec 2026 11:53:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB6D1F0092B;
	Fri, 11 Dec 2026 11:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989995;
	bh=Pdy+2b4yREQqoRLiaMQfX9J9kZVNPoBPJZpGhUJE2mg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=SOEM1/8TgO/r8dkxhPCVdOxGdUcgrLttyFDaw/BnnfQZ/DD0pqSgJZDxGT5h25wGp
	 eyXnaj/J7uHEkrVmzx4v0uJajO6LGjzjjqFMd25MT5V7yls7mhQ98br9PZM89CbQm4
	 JzMoLf6feEc58Gm6rMDFcjTtB+t5iIg2ffEfP5lv/ESZwlzRyW9J7wIdeHmLNxO2mg
	 c2rrPGCjHF1cCF5EUXNeKke4PKSLkNpAPWHXVIb0EzPZZSZucSQyxvrxEfJ71+UMMC
	 ix0+irHbqD263iBf4rSBAfb9z/+fFz+kC/AEQG/H2wg13Bf1mMuns8Hw+VRuAMRmEe
	 kriNEoFUWOsmg==
From: Christian Brauner <brauner@kernel.org>
To: oleg@redhat.com, ast@kernel.org, daniel@iogearbox.net, 
 andrii@kernel.org, bpf@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Chris Mason <mason@kernel.org>
Cc: Felix Kuehling <Felix.Kuehling@amd.com>, 
 Rik van Riel <riel@surriel.com>, amd-gfx@lists.freedesktop.org, 
 akpm@linux-foundation.org, peterz@infradead.org, mingo@redhat.com, 
 kees@kernel.org, tj@kernel.org, bsingharora@gmail.com, eddyz87@gmail.com, 
 memxor@gmail.com, yonghong.song@linux.dev, martin.lau@linux.dev, 
 song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
 ihor.solodrai@linux.dev, jason.wessel@windriver.com, danielt@kernel.org, 
 dianders@chromium.org, kgdb-bugreport@lists.sourceforge.net, 
 sched-ext@lists.linux.dev, linux-mm@kvack.org
In-Reply-To: <20261208195337.14861-3-mason@kernel.org>
References: <20261208195337.14861-3-mason@kernel.org>
Subject: Re: (subset) [PATCH bpf-next v4 2/7] fork: make init_task the
 parent of idle tasks
Message-Id: <20261211-minuten-pollen-dreidimensional-23488f2bbe9c@brauner>
Date: Fri, 11 Dec 2026 12:53:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b
X-Rspam-User:
X-Rspamd-Queue-Id: 03C20160006
X-Rspamd-Server: rspam03
X-Stat-Signature: k798djct537ox93sr6pi8r6emo3nuqmp
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796989995-336173
X-HE-Meta: U2FsdGVkX1/lVAD0UTDZ1JR24a4Mr/ZPgxHW1Nkvg3xkwg0nL0atFYhm+MiRwytXsBHhNYW9/IO/EJDS/eX1Zjua6wMoM+p8tt5ZN0XaG5yAaOcdhoE1sA6ToWD/yQj+7e2bOdye9tG0BrFRGrheSvTgqkiFtSbgnzWXqOOH6FR2MPsu8s1CuPobWMzUr8vkRgF2eelW2rZSG5FSK7MMnRxXU2cuh3i1Q9yI9mKjmgVpvfZhFMXAVH8nMGkm6jdcMOGh/48IrBQlh17J3ttv0yJLgJuNwE/0LelFvaIv0V7PzbQJODSDQ+hnSO9TyiLHbrsG12CNPYcjRKDSXNqZGk7Br0Yv/MYM2E1+Sv5VZ8Kw3TcxBBdjTn6vD1aIG06ccIW0GgY/Hzr6qnY9IOW63JVqOL0HbUZwGx4vJ/1m6gEV0HX5lbVtaVkSCr/4zxMFcefj/rYCHQDmFMgKx5SYKjgEwr91DleNr3LAqvQH0KKyvwjYmQDTmTc3KfZUwtQ7sc2Ch2R26aH027bwMIJFUL8mNAdE/P4C3klwD+iABTQ0FmbNs67SeFD44i0Za1R+EcRcpJ/BX4C9TZMG6NySsnArsVjz4NGvqkkERViMRJPOTeQE7Cjd48uXCjwJY/3e19eaNM6dnZcTjdPaxLv5IZOtsrUqMRPuCzGdsTDDLJEbhxvqmp7x5eNsRUCOR8QriuVRYHpNn9S+VkIrqCHT3QKOTx4QWRlyuOmQ/NeeWObTOQByKtt7TFeWNqAKj1gHti/LVZJmVwTKbmWImN3fMaLHfoc6G4ap2qRYkaPwhzSG3jezUw8Gxq2OzvoywdUKWVd48xTvdcHfXn3g1xFoaFg32DvwRV29FswcBMhY5ynXFFqGtAB7rwKVWR+GDHbk/HqjAcLfyU3RDWesy32monrtug/GwFs1FWIwZqCMxOc2/kV4/JXO9BMXZbtAulp+6Uy14neU8jv446nPFfh
 hAPA1kZx
 AhT8wPyc58LTW3OvYsAlCWRhS0btBsN80XTqBcD99Rf9GtOl8fybPKVExLcSlUDZUohTEEnnFrOqZ3dwlCbzo296fPIlL8O4rFhcqn2YUfRA150TpyF/R3LwC1jBMnz0HNOqAcgaMY8p9sAtzHkOEhT5ukt0nq/StvH9bIv626pOZL96H1eS6OlEIfA3Rqyj/aWoA9/b3434l/xurS3bftKOXDKuJcL9jlzmOSYinbpN/LG8DjXbpVB6Adl+I3fe8n96vkKvDVoxvVhsGAP2j98f27ilIPIuJrZLOGXIc5jyq4H8juQ+gfbgHPvgIuzZUSkRXasf0kgb8jEARGPRz+kz9jNKGeOD+51yVCV4QbZx7nBoYCX/VZqqnOykra88jWcXY7QC3/x2KRXzXNmxGaWq4W0bOkMWTvmr1j3/pz9gfDJ9EJIkNZzOjiEl/C1xOqU/7fPWj6a8+u9I8pie6xysQKsVz3Xr8oliwW7lxOFDxoitgN8itxRekZ1np3n3+YF+HiNFXloZuHaNmX5uxyrwdm8lc/aIoh4tESDC4vaGUzJ6HdNlqpeK6GRZHU9tEuG+1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:28:03 -0500, Chris Mason wrote:
> The parent of an idle task can be a stale pointer.
> 
> PID 1's first thread forks the idle tasks and becomes their real_parent.
> If another thread of PID 1 calls exec, the first one exits and is freed.
> The idle tasks don't get a new parent then, because they aren't on its
> list of children. So an RCU stall warning or a BPF program can read a
> freed task_struct.
> 
> [...]

Applied to the vfs.fixes branch of the vfs/vfs.git tree.
Patches in the vfs.fixes branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: vfs.fixes

[2/7] fork: make init_task the parent of idle tasks
      https://git.kernel.org/vfs/vfs/c/ab9e830e9669


