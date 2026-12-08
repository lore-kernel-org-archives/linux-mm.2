Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B54D606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 04:13:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OPfTsZoF
Received: by kanga.kvack.org (Postfix)
	id B125B6B05B4; Mon,  7 Dec 2026 23:13:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AEA5A6B05B7; Mon,  7 Dec 2026 23:13:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FF256B05C1; Mon,  7 Dec 2026 23:13:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 779306B05B4
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 23:13:01 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id EFC60160B6B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:13:00 +0000 (UTC)
X-FDA: 85519495320.10.80E80ED
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	by imf25.hostedemail.com (Postfix) with ESMTP id 1FF94A0011
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 04:12:59 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OPfTsZoF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796703179;
	b=zC0Pt5npaAUSmNsMmfT9SJRC8nx/2BF93y8ZD0/q0yEV1QVGJQ5/O/PCMwBlVTOwVkoR+u
	qw+qkGgYWBFqBguxnVgPedbguMNTs11UnnUnkIQlaAFZBFJLjE1VnlyCy+6SAntOnxLHf2
	O8U+ZZCAmh5IlYuz4dBdgy9Q25hOUic=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796703179;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
	b=tl3bXAtyJC5nT7wlaYMj1bwIiFR6sjsHeVg0Ploqy/UxJ9xkQuP4+f3OYVbgsmbE3RWYvW
	p9jFoLO3gUVvFS3ftvnmQ+D90A2lNle+oFoHdRY7+dM267UOuJDX8DnNSCgscZS9YqrmGT
	4Ak293Z0y6COph2DJVXwzPsH5YDmXE0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=OPfTsZoF;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf25.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.216.48 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so436722a91.1
        for <linux-mm@kvack.org>; Mon, 07 Dec 2026 20:12:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703178; x=1797307978; darn=kvack.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=OPfTsZoF4/4MpW2LcjI1Ykw0YiL8Yer6gravQAQ4qpnLZUzUncieHn/pbAJuBJ7h7b
         eHuNCKXgvmIsinPRyZdXnc2iOMAeGYqMaf6RxWkqufsyuxJtDksLhC7R24aJ639/M33v
         frh6bfPkqSVxK3Lq/4ICwxVgQt9ulojuQIL5BiUbhTCwr5JpZYS5jv3JvXNZWe3XdYfV
         PCNFz7b7Qq6IIhJw0L4xWqKd8YxPXF/WJuP75OmlWBxFVbAWNsfYD1jwWyd55rIQ0Ktj
         cZDR0ECT3EB7FOnAGGpBbo8XOr2mW0w8E2MUaK5VaJH97br8V8viJN2pI1WBtPZO9CpD
         CKNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703178; x=1797307978;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eZRqZ01kAbdgzmL+mJr6fU6fUy/PwDWM3MSs60t3rao=;
        b=jQ4ymBoxJhdXjiEgCLmQ7vWJ9bN3lqCxsTvILKTk6to+WKzjN2NJxfIhTsQhNijxob
         aCDYS1zdhTU9B6qC/L01n4ltrQ8VGWP71JibH9493VA8dqq1Ej8agp/Mx6VIeSm+GgIO
         D/RNSbwpIOSsgmhwmUqv1GsLhfYROZgMtlErkl3y4dMScZTFhKQ+QFH4XLKS+DQ3UJmm
         QRmKX61pMbemXQRz3p5jsKKVXDHPXSIU+3Me33PJmQ0DDIvuomnswR4UjCTKaZUToNsw
         xHD3W5r1Tkz90IC9EGCGrCOnirfnuIVyL4I93tjbHX44RFrikML7EITBfrPHudC92uCa
         81rA==
X-Forwarded-Encrypted: i=1; AL+hErFT1L9N/reRMXQYSj6RB1GOaOAF32W1IfL9mSTkQmwz/YFvZrq22RSemErcnVVzj7g9nFWBCKRUNQ==@kvack.org
X-Gm-Message-State: AB4q+uEsWfYxx1EXFZNjRxwN2JcmfkDmXuDLWeLCDN3Zo6tAhOqqqMfs
	BiRFzC37841HpFDIXkyrOx97Yi5TKcKpdvL4KtHDNr7bkllDVE5F/gwO
X-Gm-Gg: AZFdTZfJvCQ08gZ+YI1Hqldxv/OuLp9C2kOFGZRmZ+veZd5t8wQJjfhLvFu86r9nK/M
	OY/mDs2R7n2lhwUmHha/JHbcbXWf4ljrUu0tTgKLqg56zRM4knJbk+DLQykzywkiAII9tB4T96a
	tYIb0ijH3XmG4Jgu31vCgL3DCKRcDjK9pMjuy06y45n2pyQriwRf7akg7V7hvK5HIm4RJhp4Lb6
	8LSRa8Zwk3RinuFiJLb31rTWALPutIpTau9lt81JA4gog6vbIl5YMct8AZxXH2QE9OFIYQZ1SCY
	JF2ZRdw5XN7sR5pN6Sd3zvDR2ceM//guGtipocrkq+JGHqy0cyz3RSoqFOEr7lj1OQI5DwZb3/5
	sm3tzhRbX6BmoCABH81jAplRo163aYAEyxmrc1zhtX7AZKTBGm6jam/My/nTh7RKY9n/qeuhiNE
	Mm4mzgh+5ZdYI4vxm42sKFa8jyrkl88OuqeL7SkpKSB/UTGS8yv4tqBZ9j1EYxnEuxUDAScPJ0W
	4yfOEcN1xFVG/b6b2Zf+wCRDcGKC/FBVN81xuhW7bYlAGFBG36q45QOU38xU3lplf3hFNULgADx
	aPpTAHf9a7F/53ViBeWa4KZChnFFsSboJNcnnGRgb+t5OU5TyiCXSfk+xT33FpELXtDgIcbXvMv
	j2os8+y9nUV4PIwpCSnTHP/Z6z0s5MOMNQQI=
X-Received: by 2002:a17:90b:1cc8:b0:3b3:f97d:608c with SMTP id 98e67ed59e1d1-3b84bd6303amr987001a91.7.1796703177816;
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
Received: from localhost ([153.61.198.240])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8df62c4e1ddsm4970869b3a.25.2026.12.07.20.12.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:12:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:12:56 +0000
Message-Id: <DNF24CNPGA30.LTQN77LZBKR6@gmail.com>
Subject: Re: [PATCH v3 6/7] bpf: don't trust a task's parent and group
 leader
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Chris Mason" <mason@kernel.org>, <brauner@kernel.org>,
 <oleg@redhat.com>, <ast@kernel.org>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Cc: "Felix Kuehling" <Felix.Kuehling@amd.com>,
 <amd-gfx@lists.freedesktop.org>, <akpm@linux-foundation.org>,
 <peterz@infradead.org>, <mingo@redhat.com>, <kees@kernel.org>,
 <tj@kernel.org>, <bsingharora@gmail.com>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <yonghong.song@linux.dev>, <martin.lau@linux.dev>,
 <song@kernel.org>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <jason.wessel@windriver.com>,
 <danielt@kernel.org>, <dianders@chromium.org>,
 <kgdb-bugreport@lists.sourceforge.net>, <sched-ext@lists.linux.dev>,
 <linux-mm@kvack.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207195925.14861-1-mason@kernel.org>
 <20261207210718.14861-7-mason@kernel.org>
In-Reply-To: <20261207210718.14861-7-mason@kernel.org>
X-Stat-Signature: aygz3xe6o37wfxubwx3g4hbmirndy3pm
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 1FF94A0011
X-HE-Tag: 1796703178-502621
X-HE-Meta: U2FsdGVkX1+jDB2a8BuVI5WE3aB6T/L0VvuS3Pkir1y30mmmyEi+vmNVqad3FysYvAuIdK/TqTN3tQpbE5Ot8t4jHksFlU3CvkZeRLblIpc/JJWtthUFPIfQTIoC3q/BzcpVZaesws+Q9wixs+Yxr5sPrSHHK+D0U/zadM+X7lpcXQFh2EROVOD7ZPuAgw4awJ4XjpVfd8/dVRvrDzbby7COgsKXu6S3Z7IGuqGFNQVyLGMaxn7e4NlRGP1Bkb8ZBrbL3qonUeHkDTn5WrwtiTYQVC9LsuVt/MVdx0NT4xMpFKjupC3Mku21xbxtK2/gk+1LVPLncBlVWnOHRTvQJXN5qZz7DIoJ+sTNYboXCAxpHAzvP3v5nZwcwpz5zJvvv5snqKLa+5L8/77sUv8jxEJKVYlzWeAbCYOw9g2zJPoBAJNHcKlEl3pZkjr3WHxKK4AoiZ7nWRnDtrgiGvto8YvVbH0Aqk0P9vjdmtyxOcdI5tBwo8/N76ubY2MpufiNHPrEyz1VLn9eAvzSvpHsOk5+hIB4mzOhW2LvKdLh/IQucpBWCS5YfPeRMxQS6SYkRmF2TmzaJIlz3WqLM1FzlNEjT3SxQ4oegdJ3NZK30SeIQGonACmKYNusSyjtIs8arivc1+EhZrQqVeo1PR2lkW6DhwfzFw79mcO3GqA6Pm/K39fT2oPpPzUUKTuFPlLiraRc5Rt1PDV04ILAw556pTxGGI57hwKXyi82qvmxkcctpl+fXsPpf8RBRCUfFMN3lozx+3ZZrQ6uu0NgsMBEPmAKIrZcxxDMWSMYkRDatlZgk6Zxuace/7gHa0gV5ARkMaew98F1BL0JQJ57mQKdLUVfvCzrrSPwmOZ1IH7hXci9oK7wcEBcGorOlbFRxrjRo/+wHIT1JhZdrooCGm4FGeddPFeKGHQGHn7VsQ7RwpSs+EVby7sgoC5OJ78rmfJPCTMjWSbt2oY/7jj4iTP
 d1UMghEP
 YeyyLsyD4szU80MmtVy1JEZLx+XwZ/UoTd2xN+nH+vaXV7qbUqbisl/jEyXbGrFoD4lNjo/tkT+8bQ9hSgXR6KSOqZxmzZe4QtFsqrp1B2ov5n+KiUxhaIRhlT7maYGLwR1QRRTfYeneSBfwuAC8FAQzx+Tx8uaGk+VRtdqK9lTK6HI3eAaL3gHptkZIuerVSVVSPHaT/M4VYMXaJpYyG/akSxa1mSXhfsIL6FtrIgX7s5b5eEKMgL2t2kjTGOMkv9fRx9pYUvNeuL8MdI6BzPLsg4t7sjnEiQGyEnBk8RCwCEVj2jvG07ZFpaqfXi6AM0O0iR6jCSOGzGGnwUkDt+9bf8OJ4u7Wxf+AwuY0uAZeNAw9Cgr5/JuDZA8CSY7vpfEy/be1Fh7GwYOHBAFzpDK8anoE7Vt2ON0Fd+ymnHfglY8s8OsDGah7E/dBNzmF9Wut7YCUnADYvHNQ3wx4SFZ6KbGXKO5/a+0vSFGhsu+I+R+xB0lZhl1uF1DRv6sfK0HLtrp1MWlgaMFnKtO1Ug8lwMUgRfQq++3/ANMno/ACPF46Cd47cqZTfy+lIKOLShk4HZV8D7Az35S/oS46MQhMnB+ddDpXNLAie0lOXE1BQw4pl6MJdAtX4hdbBD7UIAnNRbTTpjTkH1rmGRpfdWGxF1eNqk6tfnhOXlTIMlVQvMAcFVL0LpUb+MNaWVOaTkdB42AFgpoUG7v4CTD5THjbxoix6IPIeKfr3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Dec 7, 2026 at 9:46 PM UTC, Chris Mason wrote:
> +/**
> + * bpf_task_from_pid_rcu - Find a struct task_struct from its pid by loo=
king it
> + * up in the root pid namespace idr. This takes no reference, so the tas=
k is
> + * only valid until the end of the program's RCU read-side critical sect=
ion.
> + * @pid: The pid of the task being looked up.
> + *
> + * Programs can only read through a task's real_parent, parent and group=
_leader.
> + * With this function, they can also pass these tasks to kfuncs and help=
ers. For
> + * example, this checks a task's process and all parents of it::
> + *
> + *	t =3D bpf_task_from_pid_rcu(task->tgid) ?: task;
> + *	bpf_repeat(100) {

this such an old bpf code style :(

> + *		if (!t->pid)
> + *			break;
> + *		p =3D bpf_task_from_pid_rcu(t->tgid);
> + *		if (p)
> + *			check(p);
> + *		t =3D t->real_parent;
> + *	}
> + */
> +__bpf_kfunc struct task_struct *bpf_task_from_pid_rcu(s32 pid)
> +{
> +	/* For lockdep. The program is in an RCU section already. */
> +	guard(rcu)();
> +	return find_task_by_pid_ns(pid, &init_pid_ns);

and with ...

> -	real_parent =3D task->real_parent;
> +	real_parent =3D bpf_task_from_pid_rcu(task->real_parent->tgid);

This is not equivalent.
This would be better:
__bpf_kfunc struct task_struct *bpf_task_real_parent(struct task_struct *p)
{
        guard(rcu)();
        return pid_alive(p) ? rcu_dereference(p->real_parent) : NULL;
}

> +/* These can point to freed tasks, so programs can only read through the=
m. */
> +static const char * const untrusted_task_ptrs[] =3D {
> +	"real_parent",
> +	"parent",
> +	"group_leader",
> +};
> +
>  static bool type_is_rcu(struct bpf_verifier_env *env,
>  			struct bpf_reg_state *reg,
>  			const char *field_name, u32 btf_id)
> @@ -6665,6 +6670,17 @@ static bool type_is_trusted_or_null(struct bpf_ver=
ifier_env *env,
>  					  "__safe_trusted_or_null");
>  }
> =20
> +static bool is_untrusted_task_ptr(const struct btf *btf, const char *tna=
me,
> +				  const char *field_name, u32 btf_id)
> +{
> +	const struct btf_type *t =3D btf_type_by_id(btf, btf_id);
> +
> +	/* Compare names, as a module's BTF can have its own task_struct. */
> +	return !strcmp(tname, "task_struct") &&
> +	       !strcmp(btf_name_by_offset(btf, t->name_off), "task_struct") &&
> +	       match_string(untrusted_task_ptrs, ARRAY_SIZE(untrusted_task_ptrs=
), field_name) >=3D 0;
> +}

drop this part. it's only partially correct.
task->real_name deref will return legacy ptr_to_btf_id.
This is known separate issue. Above hunk doesn't close it.
There is separate effort to fix it.

pw-bot: cr

