Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68E7F606A688
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:32:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jmwGP9Cn
Received: by kanga.kvack.org (Postfix)
	id 830706B05E7; Fri, 11 Dec 2026 14:32:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8081A6B05E9; Fri, 11 Dec 2026 14:32:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71E0E6B05EA; Fri, 11 Dec 2026 14:32:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4514A6B05E7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:32:15 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id CF7F51A0A03
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:32:14 +0000 (UTC)
X-FDA: 85532698188.16.52A07BB
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf22.hostedemail.com (Postfix) with ESMTP id C0D88C000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:32:12 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jmwGP9Cn;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of bgardon@google.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797017532;
	b=Gg3Wigmlf0xv4BiQnQ7cYh8iIv8N79Axnbdzi5musomgcdjhUpKwfEj7XBuxUtB/mOCtLN
	lTAB9md055GPlb++pz4y2FBXa19HJA5Smb84WvuestDLongy4WakjxcWgV8GX7Pd3KVL/E
	7Bo3RRTSlL5tvVWl/7ycF5T5aKVeJ1E=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797017532;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
	b=E9EFbwMLDnbJK1bP7ZWJtCD5devHNo8KfZEv2F4DjpBUqniPPYsilqfZo6fEV+TEEWD7+O
	Sf1wJ0FO5H78hjnIIXhwKe3y4LgzW7SgBK518LfMj1XwY5GxqtcPrNWBkS7V/59vWNVjvL
	CwsEsVf7NIn1vas/sDCu3Xvvqw6/3Ro=
ARC-Authentication-Results: i=2;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=jmwGP9Cn;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of bgardon@google.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=bgardon@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso10428555e9.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:32:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017531; cv=none;
        d=google.com; s=arc-20260327;
        b=VUTHQfzQt0aknm4AER7MN8XZxDyY5DxCb/W69Y9k2v+BOodIQcnloKiJNoxpjkVTJT
         VbpxzCURhwSNMbBD7I8Tnspk8qi5sUNzX8ETARA7PiaLyxLdu/J605g6N4hx+MNVLY3i
         4sUxHum5hqrKzOS93V00R4tePju99hAWrJGAdnbw/88fRGcLfnfLQEGMrEZwqFt2qu6V
         CsRdC/1TA0bLaNNBVN/dHqeW5HeJNy3dMPYXG5Yea7PKtU6gSibK7lqnPWhhKakjvSIq
         U6QWqDPs5XeoYJ4Si9BHtE4+qp6gJhzV3x5ism2hM/5SWuENaxX3OOO3iFSO3JLYuyW/
         5PAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
        fh=t4fpCcg16qlqtx4ww4p/GCdjJ6QqaWvWnKkEQxbl5pg=;
        b=oVf7XmQBlLfARkZ0Qiqk0PPWFGnKJJuMfsIxiDszEv6Z12DelzZA8f5vNatdmU+/xY
         6UjxQisw12V0Tpmh/GOwcCvhWInh6WkaXt2ZGzUQpxOSDplqfunQba9NTDFqma7fkJ7d
         uKoOU8liZsz9Ji30knaYW8Ss7dEYoXQ/gz/7M1LRT78rsfJsnEwW13il/l+L/SNRcMjz
         Ar27WK8F/tkW3qZAAu0u3U/W6aOWjnazpAqMAwJ6Hajp+5IvXDDRH0tHnpHa35IBLu5Q
         sLX1JuEXkd45NSDERD9ZP0V5dxIuNB1pMPnnx1vgShOtaHAcQNkfBU38+ZjrqLsJRo39
         ASNw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797017531; x=1797622331; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
        b=jmwGP9Cn8rMTyPCYumOJJYmPAyUNyibgRIClrNvigDDUPz0b0xhrd1sy4MajLVnQMR
         uzr9Th82pzdOtZSGjhkzbKF9x+KOUZ87KY9TgSIfb8TXqIUfaewaB2WfKN7NzmXOdDSi
         Ugxi2S3rn3upavWgyXBEdukMgkUxPnWyVJeeoFlxp+3+4HoLTPVQZst612mJGcu4gQnn
         VKeWIuYeWRNOC1lgbyvzr/GYTyEMD2G+Md+uPp66OKgU0oFdQKIWAtxyaWXKJ8ycdORM
         XtrSX6Nt6Cmi9zh5xqwN0vLRxAk115DNm+Zuy+gqISP5oKdN0M1MOT4yD1Ihx5eZboXX
         osEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017531; x=1797622331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b6LGTKYMQ/U5SHgBA8XMQ2NvuBwRrSDIavpomSUGZU=;
        b=oGNOqRKkEVyb7sAYFI9zuluOu8hIxpVKsUkRxS4h5urzkakTobQo2Btrjj1KEBTb2n
         VGjN59EzFgeYNxgSfvqoo1fjoOa2rGOEHpzGYioDzcJImN+YbqIdV2b1BlC0vWK1+AFl
         1ILtS12K/8tOudR4oxsULKZUhcvdQAN+lBOJvm8XnSepHU1mGXmmVKGKox97aWB+C+5y
         2zl1C6I2nT0vD/gH607LTPqd+ldUbvCbPBWdpPMWAe52kM6SHOQ/60ezpoHnlNjJPhaD
         5sqOQuauA6hpl01BU91A0Q7cL5GzNLwkQSku9TPqpllvfg5GY5LGnEofda+rqZuTvjTt
         KQLQ==
X-Forwarded-Encrypted: i=1; AL+hErGSUNfR0szhUMORE31IWuiPzK2x2wQ11yjJNvcsLkY0+d7zimiLMjQ18sScGHR9d6OZDfDZMau4yw==@kvack.org
X-Gm-Message-State: APuU4Z/KXRLaa+fYOHyOy4fA7/NPB/Ey0bNecfrPpDV7qdSKKCPs38Tx
	bOwqXfv78+vbjtsz7VuTe+ACYSkilaLrI+K/rqjqz83IQKvxr+hHZi2DMeAb48R/Fb1RtH+9xHt
	Tx+QAM05wrZNXJfn22GSU/bnGRpIqkFJIG7Jn/QYH
X-Gm-Gg: AZFdTZeo6y48A3HcypepAj/lwZISBgIJY6YZxWbtrCuAAA3GvXHn4ZFoPqBQyPlWC0T
	w3UP9zRB24r1cNEbXIT6Lg5B5HxZ3eXTlspgV9DqqTZrL1FEIFB/d+zGDczz2f893Nd4/PvcjTl
	VL3rsOLuWl2TeMRlryRKHsoBaVPcSfkkUQeSo8KQZb/incMWCi4QitO7d1JEDDZPcY7ex9hkamp
	EVLr67MjYSIR6nTMjr5SW9cspd24IAm/NoqZQppGpbod7Uc/PYjxn73Mnxeqkr2x1xPCYwwuoGW
	S1V1XmoUS9BQA0CBmMFMGXLHuEtd70Y53q6KmeaCaSTzwppJmH1Ar6jtlDB86kljfk5yynPhTEd
	dlTIVSdCAkX0f0tgj4oxi+AwwMT5URR+xnprB0quXomb+KSt9GlDZxuVaH2nZ
X-Received: by 2002:a05:600c:354b:b0:4a3:5991:718 with SMTP id
 5b1f17b1804b1-4bc27a58b87mr72772195e9.16.1797017530808; Fri, 11 Dec 2026
 11:32:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
In-Reply-To: <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 11:31:59 -0800
X-Gm-Features: Aa3M54p1zDqRTr534MfEYEn883S-Zm97bsTLbBN0hshKB80KbTDQkP2cz2zipTs
Message-ID: <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, chris@chrisdown.name
Cc: Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Tejun Heo <tj@kernel.org>, 
	JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: k9wc75fru8zrueuaezbkboo3fz8x6xwn
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C0D88C000E
X-HE-Tag: 1797017532-165877
X-HE-Meta: U2FsdGVkX19P11aBRNsy0oe7YIRLhieBn5OKj/HS15ZVik9Cc7uX5Xvhcdpu3f4glGULqU/gyHNethjMmOgKJ4ZIMb1yejQaWX8VAvTCOxLxGsm2MESUAH+yLnLIfJOaRaVBBV2XOWBzXqc/t6pE4st6x/oXeIsrbrwEBVhMrpRAGTeFr4ShRYztLxt9LLe/1DuY4XPRDihoFmK6UiaD9lsVTzzNI6qn95qpq9OBq8xkT/8BYWQw3NvFuVK8yCrE8jBrHkVeuJ7tAQkA/jmfCKBaw50ydbk9XuKv/9GzcotTw0/pQv7nr4nxb9rNbAOD2+OXOigyBlvPn+mEwV9LcA/6W32+zbw2odpAPF2sBbhg4F0rP2lQ8X8VmuH4O1IcpPXEofA/iGbS/UnbqyzCyOcPqT66he0ZWBx8vIwEXQc6JE4xiy7Hg0+lsWoX3AkoneIeXhZLhXVzgnG3mIi6DcA6OD9CGz8NvoJIM9IT5UTldxkbfXsJXbDRlB0GZQvVH1uz2P/on2KXQZGiMeBGGMw/fdJbHAK7p3h5Ypi38paczrGQ4B8xUP414k8ZXAoLRbVeiZxrcnPHMuF4PxrRRIt4fqyAATA60vTTuUX6AZ0ARe+9HQv23kh8x/EJQsiMfrsmqIa3iGVnWZWu603qlbycy7zE6efheujkZnDLKyl8dvg79eEZ6ZHYq8sv8fZEW31Ry0fDZzYA2jSfTkz+1pWaEmywdc2p2fpY8bfOO57Hd9s25wlkB2TCjuzqhzroC8sJj9CKAkdIta/fG3MSoo7XfZHYPUu82JrbJortWXIPMvJNqfnh+wD6WyeBM8BQgQ3apqopAmJCiniclQSvpQFNSCsRpgOtHpXR1C/f5B5HWr5Luz2f8uf90uf621EIUw6r+Ftf4LAiF1MJXTTHP7XOGAa0luy4iX1I5m1BvRXbLBVMBaquKCwswFAf4wkK8Jt+FyEjvDP2LFNtwNH
 G8pGgTX9
 ebDV3G0mKY5VvYpTCfqox4zrU8d5HXq19zlMM/nPlLH88darzyith+rp6N9qRpyeqvYysnY7PmcZphHx+QTPiQ+51cuquOXYWw6Bcc8xTeGA17fKigEoIoTVQWdnnctm7g74RHpYAZ8J0UjZEZzhLkFLMWH9ATfyWdjPXHNBJ3FsVzitbHDnvNIBMwBhyDjYXm0CcO+Ls37eJJUaV8AqxqWVxoHj/cljyZEDfA/96Sa116OlbZ6+w4Ey3cQ9kdpo1DcNMfEyutaH8KZvFmF2doyUtc0tp2s9qOtzERCqSHqD+JU++34hRvCUWx2rfvH4OkqRhZspx0lRAa0EELcpAiCcnsddRq8/vi67Px+4O6Q1z0aVmdEtoBrE9jASlTGtAn1y8L8PhzTSRuVnivdvtg9tipN+fFt5rJHgluNNi8HhVLlrBKwW0/5ZZTfKuInq/5yZ/zWGqSywuYvBUxtcmH92hvp5hGM4hn+zT8eSkWkjxqpTdRCDeJiE6YSlxFz3V2jPMkXNwimXiM11B9K2ZJu5M+VKWCLxO2HN5ggX7uTkjgjERfLTWxECJ+gNgFGprm0pgUvIuZwDr5V4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 8:49=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 10:32 AM Ben Gardon <bgardon@google.com> wrote:
> > To make BPF OOM immediately usable without requiring clang or kernel
> > sources on target machines, patches 8-12 provide a built-in
> > systemd-oomd style policy compiled as an lskel. It is disabled and
> > unloaded by default, can be enabled at boot via
> > bpf_preload_oomd.enabled=3D1 or at runtime via
> > /sys/module/bpf_preload_oomd/parameters/enabled, and can always be
> > overridden by user-loaded bpf_oom_ops policies.
>
> Thanks. It's getting there,
> but it's not quite out-of-the-box experience I was talking about.

Thanks, I suppose I was responding to your request without entirely
understanding how you envisioned this being used, or being personally
familiar with systemd oomd beyond Roman's re-implementation.
In response to your question and Chris's helpful comments on patch 9,
I actually went and read the docs.
Questions below so I can get this right in the next version of this series.

>
> To protect one service from the OOM killer the admin has to:

Is ManagedOOMPreference the primary usecase you care about? I ask
because I want to understand how you envision this being used, given
that the policy in this series is invoked reactively in response to a
kernel OOM versus in response to PSI or some other system. (Though
such triggers could certainly be added in a subsequent series.)

Chris commented on differences in how reclaim history is handled, but
I have no way of knowing whether that's a consideration anyone is
interested in for this policy trigger.

I'm somewhat inclined to only handle the ManagedOOMPreference
initially, and add the pgscan_delta stuff in a later commit running
proactively off PSI hooks or a timer. WDYT?

I'm nervous to take on the potential maintenance / compatibility
overhead of claiming parity with or, similarity to, systemd oomd.  Is
that valuable or would calling this just managed_oom_preference_policy
be adequate initially?

>
>   1. build with BPF_PRELOAD=3Dy and BPF_PRELOAD_OOMD=3Dy
>   2. echo 1 > /sys/module/bpf_preload_oomd/parameters/enabled
>   3. mount one more bpffs. populate_bpffs() pins the maps at mount time
>      only, and /sys/fs/bpf is mounted before step 2.
>   4. find the id of the cgroup and write it into oomd_policies
>   5. do step 4 again after a restart of the service.
>      The new cgroup has a new id.
>
> quite cumbersome.
>
> Steps 2-5 can go away.
>
> For example
>
> iirc systemd keeps ManagedOOMPreference=3D in the user.oomd_omit and
> user.oomd_avoid xattrs of the cgroup, so bpf_cgroup_read_xattr()
> can read them and do its thing.
>
> The unit files that people have today will start to work.

Oh that would be very convenient. I can certainly do that.

>
> Here is what to aim for:
>
>   the user wants to         the user does
>   ------------------------  ------------------------------------------
>   see the policy            bpftool link
>   turn it off               BPF_LINK_DETACH, or the boot param
>   load a different policy   BPF_LINK_UPDATE to another bpf_oom_ops map
>
> Whether to default bpf-oom on/off at boot time is arguable,
> but if people selected BPF_PRELOAD_OOMD=3Dy, I think default=3Don is expe=
cted
> and bpf_preload_oomd.enabled=3D0 will turn it off.

That makes sense and is very concrete. Thank you.

>
> Also pls rebase
>
> diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
> index e4e680d..ecb5698 100644
> --- a/kernel/bpf/cgroup.c
> +++ b/kernel/bpf/cgroup.c
> @@ -3265,7 +3265,11 @@ int cgroup_bpf_struct_ops_attach(struct bpf_map *m=
ap, const union bpf_attr *attr
>                 return err;
>         }
>
> -       cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +       /* No target_fd: the root of the cgroup namespace of the caller *=
/
> +       if (attr->link_create.target_fd)
> +               cgrp =3D cgroup_get_from_fd(attr->link_create.target_fd);
> +       else
> +               cgrp =3D cgroup_get_from_path("/");
>         if (IS_ERR(cgrp)) {
>                 err =3D PTR_ERR(cgrp);
>                 goto cleanup;
> diff --git a/kernel/bpf/preload/Kconfig b/kernel/bpf/preload/Kconfig
> index aef7b0b..f7b4fe5 100644
> --- a/kernel/bpf/preload/Kconfig
> +++ b/kernel/bpf/preload/Kconfig
> @@ -18,4 +18,11 @@ config BPF_PRELOAD_UMD
>         help
>           This builds bpf_preload kernel module with embedded BPF program=
s for
>           introspection in bpffs.
> +
> +config BPF_PRELOAD_OOMD
> +       bool "Built-in systemd-oomd style BPF OOM policy"
> +       depends on CGROUP_BPF && MEMCG && BPF_JIT && BPF_LSM && DEBUG_INF=
O_BTF
> +       help
> +         Attach a systemd-oomd style BPF OOM policy to the root cgroup a=
t boot.
> +         bpf_preload_oomd.enabled=3D0 on the kernel command line turns i=
t off.
>  endif
>
> diff --git a/kernel/bpf/preload/bpf_preload_oomd.c b/kernel/bpf/preload/b=
pf_preload_oomd.c
> new file mode 100644
> index 0000000..ab78684
> --- /dev/null
> +++ b/kernel/bpf/preload/bpf_preload_oomd.c
> @@ -0,0 +1,46 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
> +#include <linux/init.h>
> +#include <linux/module.h>
> +#if __BYTE_ORDER__ =3D=3D __ORDER_LITTLE_ENDIAN__
> +#include "oom/reactive-systemd-oomd/oomd.lskel-little-endian.h"
> +#else
> +#include "oom/reactive-systemd-oomd/oomd.lskel-big-endian.h"
> +#endif
> +
> +static bool enabled =3D true;
> +module_param(enabled, bool, 0444);
> +
> +static int __init load(void)
> +{
> +       struct oomd_bpf *skel;
> +       int err;
> +
> +       if (!enabled)
> +               return 0;
> +
> +       skel =3D oomd_bpf__open_and_load();
> +       if (!skel) {
> +               err =3D -ENOMEM;
> +               goto out;
> +       }
> +       /* bpftool generates it with target_fd =3D=3D 0 */
> +       err =3D oomd_bpf__attach(skel);
> +       if (err)
> +               goto out;
> +       /*
> +        * This reference keeps the policy attached. The link has an ID. =
The user
> +        * sees it, detaches it or updates it to another bpf_oom_ops map.
> +        */
> +       err =3D PTR_ERR_OR_ZERO(bpf_link_get_from_fd(skel->links.bpf_oomd=
_ops_fd));
> +       /* The fd can be 0 this early and skel_closenz() skips 0, see bpf=
_preload_kern.c */
> +       close_fd(skel->links.bpf_oomd_ops_fd);
> +       skel->links.bpf_oomd_ops_fd =3D 0;
> +out:
> +       oomd_bpf__destroy(skel);
> +       if (err)
> +               pr_warn("failed to attach the OOM policy: %d\n", err);
> +       enabled =3D !err;
> +       return err;
> +}
> +late_initcall_sync(load);
>
> pw-bot: cr

