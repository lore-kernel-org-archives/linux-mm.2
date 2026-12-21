Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1E03606A338
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 15:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NcnGxTyR
Received: by kanga.kvack.org (Postfix)
	id ED8396B05B4; Mon, 21 Dec 2026 10:15:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E88B86B05B5; Mon, 21 Dec 2026 10:15:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D28FC6B05B6; Mon, 21 Dec 2026 10:15:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 92F496B05B4
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:15:45 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BBD47A9875
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:15:44 +0000 (UTC)
X-FDA: 85568339808.26.E19FE97
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	by imf31.hostedemail.com (Postfix) with ESMTP id BF8EA20019
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 15:15:42 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NcnGxTyR;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of kunwu.chan@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=kunwu.chan@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797866142;
	b=XR1nF8bGwwEGMtgWL0QgchQWPxsv9+qVp0ELSd2J8fNT+csvwmzz1hTBihmWLdXXSlVohm
	WLbc6Gs0y+Zk8vQfdqRHE5EVDvL1/R2d9k3febHlseegJNpm5SYWZlFIymy1UuxWx7MDmS
	OrBxRCzcik3Aa45RYDYVPDGEreos44M=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797866142;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
	b=zsFCDLQ36IboWJGIoAiUnXAPuHGccauXbfyknGgzx9YFMSR9OGOFJcPomp6unoWMsk8rie
	EAky/GRjKvuBAwvEDsjqwlDVpPoZp1kFdiamngM/Q7FDEKp8RZvXIc8KM3L1W3OlYEUWEC
	5cMYmhGhCnb6qEHBZrgkpJHe7iP+rvw=
ARC-Authentication-Results: i=2;
	imf31.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=NcnGxTyR;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf31.hostedemail.com: domain of kunwu.chan@gmail.com designates 209.85.128.51 as permitted sender) smtp.mailfrom=kunwu.chan@gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso2750685e9.0
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 07:15:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797866141; cv=none;
        d=google.com; s=arc-20260327;
        b=gUY7Bry+tvudBGwyge4p7vCFVYPrM0/zDwrHqYVKUP3WoakABiC+UK5og3V4cE752x
         awHH2s0t8yHiGkFc0hymTMA4oWp1+5raHjZWz9drcRo2N18Aw2Kn19hUaoozyXPrwNkn
         VkrpSSek46LcA4pAUo31R5UC/D1TKqvERJW1olWoiaednoEf51wG9nuvJ5sjB74qevyq
         NrsTmElL4JuU3Md2z1B2vpsQME4z9UbBgPY4ma1SpIPjRUj9pjqUST84rfoxl5CSUp1i
         heEWLhPyYI+Tqk8AxuheBhlP9Lk80MpIeStSDp1W5mXBxHpcPnyd5k2azbYbaSe+UNdZ
         s1Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        fh=EoWphVl0pTaAPUbcHdt47N6EA2JkTEREGQsRqr45I2c=;
        b=AvqqCQAmXJW6L4BMI4vJYHi1pk0vug++DaEJkDv33eJR3uEycWmZXJB1/B4Nw7lZdA
         RjBe1YjM42RjJX3wR89r9vZylCqsDZqe8OxfaGPy/VocfaihQYHK0R061mtrxOnjTKUE
         eZcZjiEA9dtZryrzzuPvjo+Iltd9kuwnHj54FzTWhHwQNFaatsvHLBqUUlecFAq5gYnX
         QyL49x1K50iVvIqcWkDzdnc27bQqu0znWjeNMZXzcD028La7o2/m6ZFL1ey970YSrGLc
         re3gz7OQffMiOCRPhiMni7knIDXz8NGhgG/+syxau4qQWQKxLTKKbJJyD+1FP8uqgFfF
         KRsA==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797866141; x=1798470941; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        b=NcnGxTyRGn25u7x2h3ThBBPLgxI890hw0j1r+qQ9oUuFSx+nX1cU9C/bjq6VkhNqdD
         zguMtVDXVsgizlukv6K2PB9fMi1mBrs9iXqb5uPETCmm4lq5XvupMLzt1rCKqYp42icj
         NdtFHVHFYMAUUgGhQu1wLUhkvAvwhm1+0L880yRDiRxRkg8iHXUVdwT8acJuM6+sSZtd
         e/Eeqj5mlIbZ68f8J2RtcwiBbH3cmsTuuO19HvJTkCKNbtwJvOjHjIkCoc95hwaMNMC4
         jyswF7pwtbl6TJRLVRlBRhzGGDTMo+s0S0uf6mVtJpdoJ20sN9oSKAt8DJL0RdlOXWr0
         xkjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866141; x=1798470941;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOuHU06YyLBAOHKP1GdR13vySGWkqYfK37zotJfXkCA=;
        b=l8cRBeqR4JqaRXgSVmCgEtdpYvVWlwDazq/RymnqzuGUJ0kiOyFt0bCs82kyz3XQJk
         QLj+W+Cb+awq8g5zPBIXIHDzSrM9og21X3M4PW6futr4+5vzneDK0cX/oS+G6OMBRDZ2
         3r0efZKf/ZL1KIKGytEM0ph9iNssWyeV038xE4qVM07CaVKKViDeTg8a7WC75GACmqg2
         eZFIB3qN4VavPmKO2B3FGi+CGfZdpczzS7ZMYSeTYL8Oxc5E+GXQdKLOnrbsbAeqgsV8
         rZig9m+iY/LN6AvVGL0QVB41WKXfjnFRn4hUhzWxOfltn44yWBmeYX9pv8l6IAuKkgvL
         UvyQ==
X-Forwarded-Encrypted: i=1; AL+hErFjyFAF3uPQPqExGLnaGrGYVa+mcWrswXMUOkEEXbtquzMsBJi/JQ1/Yn27LWVs3pZ1/86iXbHEgA==@kvack.org
X-Gm-Message-State: AB4q+uFPkoKrfJPhfffOOL4q27zhHh2X5M3sUYtzVIi3I5MoUItiU1fS
	GAA0Vh5L9PwaK8feByXt6sHGYxWY2gvFzcU3WNh2aUeOMxmbuMpj56Hu1TR70PBgSUMm+6VxbaP
	+hPM0yLdjk7EWdycE9YJBVKrP7okm7jt3tm4m
X-Gm-Gg: AZFdTZctPvjgULJTcI7unV5tlWbYn6tLwqeFmQlsprSfm4w320viTENSf4Tov/58/sj
	SMGVB1+n057og0HXbIhJLrpTQ2Gf1X+BP5CuOELY44AGCKJkCvAEir7Ab2fGHNC70Vjzcg7mp0b
	n8dSWPLC9F7Dc/Iv9B3ZU749Yk5vpRGPBA+mZXVcFKP8cNdeBTMDVX8oxuxGy0iGpzMuLpFAV7D
	dUTPLa/lJNH49PNuCzMK03Sz46o7EqpTyeuqPEQl15VqNeW2A3Yuxt6KYCdM+A7QySbzin3Guxu
	1ZNPs2oNdA0yRa9RxTQ9XByEX6O9OgLSUz6EzUTZgoY2Rv9gHjGumhNXH0WkOnr1eMVCssZwBVx
	hVDYHXZ2/UtQT8grzRYT/Pijz6cmMt0GEgmfT3yFqYS/6NTR0tCsV9dEjGJrn0oY8OBGPgSlZYA
	zG/h7/VNnL8+mAlliTPecGmkFhaMWhNu9tlb3HVVKZveJ8y6W+Cc+WYXEntKhENeKU7KcMGTGjt
	nPktdKHUwIiJxL5xZgBLFi4+g==
X-Received: by 2002:a05:600c:4ed1:b0:4bd:c706:71c6 with SMTP id
 5b1f17b1804b1-4bdcce28fa0mr5660985e9.7.1797866141067; Mon, 21 Dec 2026
 07:15:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217205838.42752-1-ravis.opensrc@gmail.com> <20261220193709.65224-1-ravis.opensrc@gmail.com>
In-Reply-To: <20261220193709.65224-1-ravis.opensrc@gmail.com>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 21 Dec 2026 23:15:00 +0800
X-Gm-Features: Aa3M54pVEVyjFWNPfjMtfIO9bD_ANQjzLd8AXGTk9DNQSh_B_VWtctjsfGPvn-E
Message-ID: <CAN_Opa8Xy7GbqTttUfL70C2-gTRFAONNTP5ShFUx=+SHVj29pQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm/damon/core: add damos_quota_goal tracepoint
To: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
	linux-mm@kvack.org, rostedt@goodmis.org, linux-trace-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: uy6hme3ipypxrr4aapz579bjpn8z139f
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: BF8EA20019
X-Rspamd-Server: rspam07
X-HE-Tag: 1797866142-497184
X-HE-Meta: U2FsdGVkX18MnlZy0vqDV4K6Y7UrrRMD0J24JVqM+qDcTV4pw5OKCrvEHu5JjbDHm8NyVwWavLdYRQ7y4Xk6vjeLjMTLfrqXGB2rHAVn8Y35Fon4b3fTjBR1e2uMBFGHc1t/SCbwNqo54o4F0Hcj/adTgKOd3VQpSOwPu1R4CSNJuS0ACjrsK3GF0Nhnnm1RvbGPox3HHHBX2/CBq6PXuyf+gySB7TxMeK/p/XxYxOQyQ3ZhY/kR2ChmGqyH6mPMjFl2KfesI6dSp6MbKNozeujao4U0Hz4qUQadOjx9vMaFJeEv1V1DHjOKLfg9NKszltXujI8baUMu7zIRraXDDv5JGT90GGxblRQdDNEVUzf1QFkz+nIReVKyPAyo45trWB6jeV9cxKriG9nzzgHwlP3ZPGJdeb6tUIz18coJjW41v2RTBwCbKGItRdgjhydKbyP6wOJf5V0D7nkDSnGqQisQ02k39WyOzBp+O7lU1Iz8ZhDD5HeJnYluBK0vpkWtkWzJ2aYfki/CbIOquaCE2sGyGjZB12cCU1UDi3wcrz7unWrbXS84mmLdKPtbL4ZazswI5/TR/6QYwHtriPNR2KEIM14KI5ot4TBZMQruMIXVtWzAW5tJxd/VYhl3bu/nt2SSVMrAXO8ulZeWyocmvnxi/BzRyPyCRmVZ9okYYPh662xKYgWQOdT04pVY/t1wK1ZWXzV9f+nR1H29VscPCQQeP/XgCWaV6IDu3rF6IAN3eN/mQ04hoPfrdTOBagq9wRAN/3beIKRbJiWjNsAy1bQUfIcejZj72bLX5V1DocylCWT+O14VIR7JU7hMROmAPKgVK0eXelARo6Kxo2nY2tsh5moZAsEVHz+v1/EHayvY/e4lMoyQnCw8VDr5JzmPtvnDLvqDI91c0+mvOZn1IqzZtz0pXuOzTfBrv5O0WZyLkaTI2psEH3BGeUWklt5lGl+QIplkL8QMZii3IuC
 vq0Bcy6H
 FQuMIXYb+aVeDo02v2l9Wx+yLp/0P4lHyKVk7Yh04RjLo+eAo2/Gr4dE4w8TIDUwRxHNj5Q+9X5GlH0M71Xn7ET4c40Jr3yWfGLJjHFyIIN+p2uBx+ZSJbApYf997yJirNT51XbnBbg432lHRYgKRM1k2p2T7I9G93wU+woyZJJvFjxDlB/0rKv5N0WjDfTUTT1n7uropSpROfqS5FQvVuVwUOqq7bX4hKTB71RdONVvW+m6XufwZzmu4Vd/uG2KlLUssEFZBU0Vu/WI0wR3qggT5oTJV570VKiO0Rm7u/K/rLQ42/Y9KQgIC3k8K7DqwWGB80eMEBBxYcBSFWlLpOIJLAI+1lcQAerq+KSFaD4KrFiOMUtW4Rgaerj3zeWuFsQd2nOOdrfAm8Bp3Go5u8rJy6sq3gmccHnom5/6lkM0uAyMkRZV38hx25D55406CXVN/ZJsEU7ILFLHx4vHgUoqapvJifuHIvprkFmlY8QmOSFYkMq9FDStzXJUMAUy+T4QWSoxDnRq2O0aTwWDezPD/G9PuoM2ML5Q/yH0ZAvMd9nGEMjRsO52OE7AeHd5yQAcaNYIrYjZwmLXiVE7Q/RvswlZC3VdmSQ48rGg+tiKuA9iyL7c3mbgygQc3nMtoc06mrINuHRc75ygNdzOvojRbyeE0bCjaPBscfF4sNtbu1IdUQv8uH4O/P+HDf79f1V57TnWSMEhAxzW3IaT2CvaiZBjBWBZovNIWsEJ0XQG6FLKcB33lxUer4sPMBAxskZ+6NYJk/reIQ+L+d81pQUIDjw/3ysMtw99s
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 3:37=E2=80=AFAM Ravi Jonnalagadda
<ravis.opensrc@gmail.com> wrote:
>
> With the temporal goal tuner, the effective size quota only tells
> whether a quota goal is met.  It does not tell how close the goal's
> current value is to its target value.  User-space tools that adjust
> goals at runtime need that to know whether a change has settled, and
> the live current value of a DAMON-measured metric such as
> node_eligible_mem_bp is not read back through sysfs;
> goals/<G>/current_value only stages user_input values.
>

Hi Ravi,

> Add a tracepoint emitted for each quota-goal evaluation, carrying
> context_idx, scheme_idx, goal_idx (matching sysfs goals/<G>), and the
> goal's current_value.  The current value is the one used for the score,
> after complement handling.  context_idx is zero, as for the other DAMOS
> tracepoints.  The indices let user-space tools associate the value with
> the goal configuration they supplied.
>

Keeping this consistent with damos_esz and damos_before_apply
makes sense to me. Thanks for addressing my comments on v1.

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

> Document the tracepoint in the usage guide,
> including its fields and current_value units.
>
> Suggested-by: SJ Park <sj@kernel.org>
> Signed-off-by: Ravi Jonnalagadda <ravis.opensrc@gmail.com>
> ---
> Changes from v2:
> - Drop metric, target_value, nid and memcg_id. Keep the
>   context, scheme and goal indices and current_value; users
>   know the dropped values from their settings.
> - Use trace_call__damos_quota_goal() under the enabled check,
>   as Steven Rostedt suggested.
> - Drop the redundant comment and wrap TP_printk.
>  Documentation/admin-guide/mm/damon/usage.rst | 37 +++++++++++++++++---
>  include/trace/events/damon.h                 | 26 ++++++++++++++
>  mm/damon/core.c                              | 19 ++++++++++
>  3 files changed, 77 insertions(+), 5 deletions(-)
>
> diff --git a/Documentation/admin-guide/mm/damon/usage.rst b/Documentation=
/admin-guide/mm/damon/usage.rst
> index 3258139dc1a9..7a906c3d28b5 100644
> --- a/Documentation/admin-guide/mm/damon/usage.rst
> +++ b/Documentation/admin-guide/mm/damon/usage.rst
> @@ -1077,8 +1077,9 @@ Tracepoints for Monitoring Results
>  Users can get the monitoring results via the :ref:`tried_regions
>  <sysfs_schemes_tried_regions>`.  The interface is useful for getting a
>  snapshot, but it could be inefficient for fully recording all the monito=
ring
> -results.  For the purpose, two trace points, namely ``damon:damon_aggreg=
ated``
> -and ``damon:damos_before_apply``, are provided.  ``damon:damon_aggregate=
d``
> +results.  For the purpose, trace points such as
> +``damon:damon_aggregated`` and ``damon:damos_before_apply`` are
> +provided.  ``damon:damon_aggregated``
>  provides the whole monitoring results, while ``damon:damos_before_apply`=
`
>  provides the monitoring results for regions that each DAMON-based Operat=
ion
>  Scheme (:ref:`DAMOS <damon_design_damos>`) is gonna be applied.  Hence,
> @@ -1091,9 +1092,7 @@ While the monitoring is turned on, you could record=
 the tracepoint events and
>  show results using tracepoint supporting tools like ``perf``.  For examp=
le::
>
>      # echo on > kdamonds/0/state
> -    # perf record -e damon:damon_aggregated &
> -    # sleep 5
> -    # kill -9 $(pidof perf)
> +    # perf record -a -e damon:damon_aggregated -- sleep 5
>      # echo off > kdamonds/0/state
>      # perf script
>      kdamond.0 46568 [027] 79357.842179: damon:damon_aggregated: target_i=
d=3D0 nr_regions=3D11 122509119488-135708762112: 0 864
> @@ -1123,3 +1122,31 @@ fields are as usual.  It shows the index of the DA=
MON context (``ctx_idx=3DX``)
>  of the scheme in the list of the contexts of the context's kdamond, the =
index
>  of the scheme (``scheme_idx=3DX``) in the list of the schemes of the con=
text, in
>  addition to the output of ``damon_aggregated`` tracepoint.
> +
> +Another tracepoint, ``damon:damos_quota_goal``, reports quota
> +goal evaluation for schemes with automatic quota tuning
> +goals. It is emitted once per goal each time the scheme's
> +quota score is evaluated, for example::
> +
> +    # perf record -a -e damon:damos_quota_goal -- sleep 5
> +    # perf script
> +    kdamond.0 46568 [027] 79357.842179: damon:damos_quota_goal: ctx_idx=
=3D0 scheme_idx=3D0 goal_idx=3D0 current_value=3D5731
> +    [...]
> +
> +``ctx_idx`` is the index of the DAMON context (currently
> +always 0), ``scheme_idx`` is the index of the scheme in the
> +context, and ``goal_idx`` is the index of the goal in the
> +scheme, matching the ``goals/<G>`` sysfs directory the goal
> +was configured through. ``current_value`` is the goal's
> +current value as used for the score, after complement
> +handling, in the units of the goal's metric: basis points
> +for the ``*_bp`` metrics, microseconds for
> +``some_mem_psi_us``, and the user-supplied unit for
> +``user_input``. Comparing ``current_value`` with the
> +goal's configured ``target_value`` over time shows how
> +close the goal is to its target and whether a runtime
> +change to the goal has settled, which the effective quota
> +alone does not show. In particular, the live current value
> +of a DAMON-measured metric such as ``node_eligible_mem_bp``
> +is not read back through sysfs; ``goals/<G>/current_value``
> +only stages ``user_input`` values.
> diff --git a/include/trace/events/damon.h b/include/trace/events/damon.h
> index 4dfc9467ea4b..adaea64f647c 100644
> --- a/include/trace/events/damon.h
> +++ b/include/trace/events/damon.h
> @@ -74,6 +74,32 @@ TRACE_EVENT(damos_esz,
>                         __entry->esz)
>  );
>
> +TRACE_EVENT(damos_quota_goal,
> +
> +       TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
> +               unsigned int goal_idx, unsigned long current_value),
> +
> +       TP_ARGS(context_idx, scheme_idx, goal_idx, current_value),
> +
> +       TP_STRUCT__entry(
> +               __field(unsigned int, context_idx)
> +               __field(unsigned int, scheme_idx)
> +               __field(unsigned int, goal_idx)
> +               __field(unsigned long, current_value)
> +       ),
> +
> +       TP_fast_assign(
> +               __entry->context_idx =3D context_idx;
> +               __entry->scheme_idx =3D scheme_idx;
> +               __entry->goal_idx =3D goal_idx;
> +               __entry->current_value =3D current_value;
> +       ),
> +
> +       TP_printk("ctx_idx=3D%u scheme_idx=3D%u goal_idx=3D%u current_val=
ue=3D%lu",
> +                       __entry->context_idx, __entry->scheme_idx,
> +                       __entry->goal_idx, __entry->current_value)
> +);
> +
>  TRACE_EVENT_CONDITION(damos_before_apply,
>
>         TP_PROTO(unsigned int context_idx, unsigned int scheme_idx,
> diff --git a/mm/damon/core.c b/mm/damon/core.c
> index 5077eaf32a34..120a91fda46f 100644
> --- a/mm/damon/core.c
> +++ b/mm/damon/core.c
> @@ -3906,19 +3906,38 @@ static void damos_set_quota_goal_current_value(st=
ruct damon_ctx *c,
>                 goal->current_value =3D 0;
>  }
>
> +static void damos_trace_quota_goal(struct damon_ctx *c, struct damos *s,
> +               unsigned int goal_idx, struct damos_quota_goal *goal)
> +{
> +       unsigned int cidx =3D 0, sidx =3D 0;
> +       struct damos *siter;
> +
> +       damon_for_each_scheme(siter, c) {
> +               if (siter =3D=3D s)
> +                       break;
> +               sidx++;
> +       }
> +       trace_call__damos_quota_goal(cidx, sidx, goal_idx,
> +                       goal->current_value);
> +}
> +
>  /* Return the highest score since it makes schemes least aggressive */
>  static unsigned long damos_quota_score(struct damon_ctx *c, struct damos=
 *s)
>  {
>         struct damos_quota_goal *goal;
>         struct damos_quota *quota =3D &s->quota;
>         unsigned long highest_score =3D 0;
> +       unsigned int goal_idx =3D 0;
>
>         damos_for_each_quota_goal(goal, quota) {
>                 damos_set_quota_goal_current_value(c, s, goal);
> +               if (trace_damos_quota_goal_enabled())
> +                       damos_trace_quota_goal(c, s, goal_idx, goal);
>                 highest_score =3D max(highest_score,
>                                 damos_ratio_bp_uncapped(
>                                         goal->current_value,
>                                         goal->target_value));
> +               goal_idx++;
>         }
>
>         return highest_score;

