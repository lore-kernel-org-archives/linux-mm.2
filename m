Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CBE4B606A322
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 08:55:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pSD43mKN
Received: by kanga.kvack.org (Postfix)
	id DD4EB6B00EF; Wed, 16 Dec 2026 03:55:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D865E6B05B1; Wed, 16 Dec 2026 03:55:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C74926B05BD; Wed, 16 Dec 2026 03:55:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 60D466B00EF
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 03:55:20 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4BE3C120EF2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:55:19 +0000 (UTC)
X-FDA: 85549237158.10.5584B3E
Received: from mail-qk2-f7.google.com (mail-qk2-f7.google.com [74.125.230.199])
	by imf02.hostedemail.com (Postfix) with ESMTP id 6D6C080012
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 08:55:17 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pSD43mKN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of memxor@gmail.com designates 74.125.230.199 as permitted sender) smtp.mailfrom=memxor@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797411317;
	b=8HUqr/MkNb+klXzVKakjFhzkWP/rIxxaMPFesKuH0qXUS9mJfLQSWEf56Gyx/gpcoE/gJw
	TCP+twcg7o0pP3hkDfYJJt2hS8UxFzVzLs0ZWqktACYzbdpOHpfGV4akDQy+BbQQSiYUCc
	sjZwqI6h9j/slPiNPcM/+u/yv7GF+hc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797411317;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
	b=4E49VMY+ChJm6z5kf9YPq66dHZYOpPrxoEguMGx73pvDHEHxoXVCQ+yKSHxXypw02u60Cw
	vgURRDRycNWXEfCydhxgFF9jai70BwaEBjEztgvRoqB+DHxxyzmc1hdG1HYD2VIk5ZtbkZ
	2LpijUMgCQk6ZL/yNZevHiRlUOnmY5M=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=pSD43mKN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf02.hostedemail.com: domain of memxor@gmail.com designates 74.125.230.199 as permitted sender) smtp.mailfrom=memxor@gmail.com
Received: by mail-qk2-f7.google.com with SMTP id af79cd13be357-945f95a738bso89179185a.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411316; x=1798016116; darn=kvack.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
        b=pSD43mKNkM5MsVeOUphhCsmnUEMi4md1LZpPXnMKDGfrdvyVzGo39jB5sqRiG4qYJM
         rjIg6A0qjfhUOMpM7vY1s15AUbg0o/nPfdCshruqjDw1pd4Jg58ifIB272FpJPshyLEV
         P4vUoTdAngJ0PVdTD5hLaY78p4KKj5gRYu+tPZXncPi0irM7FT0fRv6qqpzBao4i0SdT
         RRRz6uHhDB+rOdxLtcqvxyHibkgFxbEZxU6B+djxiOfe2/P2+VdejbIWYtJ3s+IdImHY
         k+2OqE7WMjQlViEaqy0aknp/mVlnJR75EZWJ9pymM3YwXq1Vb2PXPt5dsVTglmPRa6j/
         NQFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411316; x=1798016116;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1Z46j7rgjf3Vbrckws7oL4mmccH02MJ83ovEZbzlA8=;
        b=2mHujPPFkdvd6KTHX45myzrcgugU37B7LXcScrwYAnH1VEE2jTA4SH/IolyFeATVjt
         MwCIRW0jqa+Fu8Yh54pDTOgWJYsBtzMAh6g8Z/8Z7d+JzzBvD2/+JAiF9Esl9LPivFf1
         wRWb/ToJ9tWatuIlBGkoRjV3jqmJCbVtMQvt1ziXtXmzpNklpTys8gnU1vinbspAty2/
         41rwNleNMSX00CqvuysxTZS3rO5/W41+SY/Bt9yvwvEuX1G4l3bUIPddNXdokbh3NbMi
         nfUeKhZBRXfstPHxDzFSpHG3pxK6I5O8b/hhfbsfg+Fh8r8ceAFJZateGCk4AYwH8Ca6
         l8KQ==
X-Forwarded-Encrypted: i=1; AL+hErF4nIc0eKDdf36o8anCCKDQlXw16IkqYIUMV0e+L7z4v9/pXcfT2NmftITf9OHMwGs54EOOwxBsMg==@kvack.org
X-Gm-Message-State: AB4q+uGSgD1ntWp47VvL+Hbsq29p+vEKgNg4SjPr+uV8QDztx0Nu9uUh
	jjnRKw+kPL4giP3iJ7/jH2uHLlfsU/jxXO7GEYXCihLjfyErLeb39XTL
X-Gm-Gg: AZFdTZfp9z/zKIfoaj87FK5AF4Vcy9A3uOiTwFvGrsZfDaN/FkYVUE4Codi4OzYWTzp
	GoV4w+nhmj+tMIlpj50znBzKimWVNKE2dfQuDFao08MMHKH2eRWvPEqOj90xoAe96iJPsO/F38e
	doJxrxb/mluocLXx1VUSrFyzXgx30EdEl5iXogzDhSGqorQVJF4mgKUe5JkwCWrTUDJexd4JzlS
	p9cn1awX0rD0lHBK8OqDVu84L8ilGl009Pi0ZaLzYV3w8UEL+22Pvh4D5qOQdus8MW7jpPVQihC
	VbqhbOe4TI529AZBnILG5alI79N4hOczaU6icpGkHcxB0PWCqvxBUMablpm6PpNeTllc/CRhbLf
	3Lp16STDgEkGS1EYRxzuttFtYnZWwRT0E1ZArdV+ISKUCng4joObEB42xxfh1T5cH+1fVXmYCU1
	+lbbZ0ojUYHYkIfZDZ4dFH6aVxLLFjfZMDuLVAzw4HUpD1wCkaD2Km9V+X7NmmXAFRQagbY4aMb
	K0BEFD17t9Ywt3Wzs4bb7EyTD88th1ByrD+lz/CJOlnuR+TTGTYBhExotjZ7g/2UbdizzVD3H6g
	+pdijlJiGe94QTwC1prIKgBUYOG9L9WlS7wUvujuP3boTkrwnETb875H8BYtwT0iuYKX2HBzA4V
	28hKEhvwGYlElSMCyaREwgEQmQqb+Ov8q2oKQU8qZNuX9Jtq28YGEsJBNCyRF854lXpUd9ctRMX
	DzJws=
X-Received: by 2002:a05:620a:414d:b0:94a:96e:82b with SMTP id af79cd13be357-94d485ae24fmr364563385a.51.1797411316400;
        Wed, 16 Dec 2026 00:55:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:73::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm88263285a.39.2026.12.16.00.55.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:55:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 09:55:14 +0100
Message-Id: <DNM14UH7JKGE.1887S3BQ503S2@gmail.com>
Subject: Re: [PATCH 12/13] bpf: Add the css_proc iterator and drop
 CSS_TASK_ITER_PROCS from css_task
From: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
To: "Tejun Heo" <tj@kernel.org>, "Johannes Weiner" <hannes@cmpxchg.org>,
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <bpf@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, "Oleg Nesterov" <oleg@redhat.com>, "Zhan
 Xusheng" <zhanxusheng@xiaomi.com>, "Zhan Xusheng"
 <zhanxusheng1024@gmail.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>
X-Mailer: aerc 0.22.0
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-13-tj@kernel.org>
In-Reply-To: <20261215205342.1042564-13-tj@kernel.org>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 6D6C080012
X-Stat-Signature: oeh83noi6a7uxg4q1oz4h3onk5h7irtg
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797411317-560399
X-HE-Meta: U2FsdGVkX1+oS42I3sxetVO3Pa0fybCaNeQy5L3r6SkdEDBFv3vsjz+Hwagy67GvoG9MkIrJk2rdDHqR0HguGhm+XMrI3eOEBDqes34Iar3jR9QJB6ZmZv9Vay7eR4AwXkCioQkNs57X4TEPNueGeUyY2PuTNdgFu8Tq0nGRVoaomcfEqD/KN6gKp/e7jYstKvR2ryeGAiKzKrkQS4zKvEHXZ2rbFIpDzacVnfTtYmLUyO3bVueLUKQJpELth7YZTfM2jYjnJoiiXAfD7+/7W9fHl05QUTf+zPxBAHgzhwrkoBepOXJmDlmtvUz9DEXRqcUtM3o+aoT/w4QN6g+GwFgWvEGrqvD7EfhY7hExM9KXUZwvRX98jtFHl1vuEFvgGojMCdQZSVWU2uHF2f2nZswNm5nkKIBWu4m8eQsXZ0tXsHV9ZdfxJUKmWk/YPSDykfOo9CdR9MMlIL3SJu+cgwQe9ktrDeVsegmaFPQmq5N1RfaZydm1DalbX+y84yyL3r2JdZb5i1s1ZwtCKKCvBHjVo3ZM80AgdXUHBj6Ocr1VtQ4zFLL20F/D08EaAFixkGjCTu82bCfsOfPfz7uJdbaNxpi4HoiA4g8oeLdohBTMRXfL2PXbKapaFZEnI9ZT+61KA1JrehVtPewHPaWJr0/R+0STmoMQH3CjCihjafk1/mpMnJfC/03NVjLrHlHQQjA5eedtuHtEtH2q68kssAUH3tyOg0/Y1k92c6mFElqrz2SuG+KqEhva6Dx7EN+nA3vSH9jh9IYeLfe97CjkiGP1XWb9lP1635jUoO0+7UOJxKCT+n6z0wy0awkVlz89YNaYMUVpo+llL/cG4lM4fD80TQbTyDXZ4KtQhdgmvg1aXY056JEl5pQXD3duwOqf/0wNhKqBjacujIXbaMuXslLHgUWyBNYFbxUDvUtMvsJcQFseQ2YVXkrq/ecBc3yh8Eg7F+PmDBWg6RLZFLC
 57+QR1AM
 j245C5io7HPOpMbunCff03uq1+Rft/npB/hsUtpUN5idosFHiSbCGHAlq3XBDkF68tx4LT3ShIO+qc7JN8Crt5TVWwvlz/7/o8QqyBE6BBV5KqacRWz8lJjFKnXb1xhUHEmk2Dlc7gBP5qgmPyXRn2or3NIHA0HnpTNsGwWtLwW4mKQJoZMUAwJl2kA8P47BPoo+7Crmuqf9PL/kYX8o5xvrwnGGnHH7AvkGbZ79g8ule3fJtIyIVOxf7orSsWLkDgvlN4wY8Serc+guI0uuq6qsqkEKG5c7k8sqzCDhBzsB0aaaPBH6qqhrGizrnn7BGMhLTTpcCeuqJd78L3CK0cy7USSZ3UJtyzICttwRRHqZdUDyuUqhH+7e5MFn8PoXg+tEJqneqOC9lmNx1FQ2FAmE9X+a17IsorN0WCNVW4nxXCbYo+qB0Rc4FReFy1XyxTvVTWsWgji+UxYNkgipp2cFvTWBGBnl6iFpYFBZiwnOsJgcuQ4LJVe7XnuZdpfTEr3cbRgGqdNmqmH7KhR+mR+NCQiEiAR8s6z2rFBgTLumm2LTSYs/ZhJPJ+F6I3zm2r6Ng4AuNQHcxfGxEhhtHNc1oyD2JQ8z08U1kfN/glws5FcQkF8zoSInaODBn0JQSp5UEwoDxkAFA7m7j0xOCkmudcYHmPVe28ZITLnHeOJQvhXRDf1JOBq3PVdzWiTKXaKiXRCZFleCJF/CKsEBZohDox1ooLv3Gufgmnc/ifOVl0WD+JRHf7ZIvPM93qucoL0b8HhX9znYFuBm8H+QPHKSlSnmUaWRcwx5NXUAuimJMOjOSfTNIMg+lV0ezaprXk532urTWIS1E3asuHaCvA7if6SEBCPngOUJW3jPziekECKAc/I9E4/OCfXb8mtlq/D4z4U5fyA/r4X0SfYq2hU29PDnshf4VuwYK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 15, 2026 at 9:53 PM CET, Tejun Heo wrote:
> A walk of a css's tasks with CSS_TASK_ITER_PROCS returns the thread group
> leaders in it, and that is how cgroup.procs and the memcg OOM killer list=
ed
> processes. It is wrong for a process which is migrated while its leader i=
s
> exiting. The leader is left behind, so the process is found in the old
> cgroup and not where its threads run.
>
> cgroup now tracks which css_set a process belongs to through its
> signal_struct, and the kernel users walk processes with css_proc_iter.
> CSS_TASK_ITER_PROCS is going away, and the following patch removes it. Th=
e
> css_task BPF iterator takes the flag, has the same problem, and is its la=
st
> user. Keeping it would also mean keeping css_set->dying_tasks, which hold=
s
> exited tasks only so that a walk can find a dead leader with live threads=
.
>
> Add the css_proc open-coded iterator on top of css_proc_iter. It yields t=
he
> signal_struct of each process, as the leader may be gone, and
> bpf_task_from_signal() returns the leader of one if it is still there. Th=
e
> iterator takes css_set_lock like css_task does and is allowed in the same
> program types.
>
> The css_task iterator no longer takes any flags. bpf_for_each() ignores a
> failing constructor, so a loop which passes CSS_TASK_ITER_PROCS would
> silently run zero times if the flag were only rejected at run time. Have =
the
> verifier reject it so that such a program fails to load with a message wh=
ich
> points to css_proc. The selftests are the only users in the tree and are
> converted.
>
> v2: Mark the flags precise so that state pruning can't skip the check.
>
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> Cc: Oleg Nesterov <oleg@redhat.com>
> Cc: Alexei Starovoitov <ast@kernel.org>
> Cc: Daniel Borkmann <daniel@iogearbox.net>
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: Eduard Zingerman <eddyz87@gmail.com>
> Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>
> Cc: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
> [...]
>
>  	return func_id =3D=3D special_kfunc_list[KF_bpf_obj_new] ||
> @@ -14884,19 +14895,38 @@ static int process_kf_arg_ptr_to_rbtree_node(st=
ruct bpf_verifier_env *env,
>   * Any sleepable progs are also safe since bpf_check_attach_target() enf=
orce
>   * them can only be attached to some specific hook points.
>   */
> -static bool check_css_task_iter_allowlist(struct bpf_verifier_env *env)
> +static int check_css_task_iter_allowlist(struct bpf_verifier_env *env,
> +					 struct bpf_call_arg_meta *meta)
>  {
>  	enum bpf_prog_type prog_type =3D resolve_prog_type(env->prog);
> +	bool is_task =3D is_bpf_iter_css_task_new_kfunc(meta);
> +	int err;
> +
> +	/* bpf_for_each() ignores a failing constructor, deny the flags here */
> +	if (is_task) {
> +		if (!tnum_equals_const(cur_regs(env)[BPF_REG_3].var_off, 0)) {
> +			verbose(env, "css_task_iter no longer supports CSS_TASK_ITER_PROCS an=
d CSS_TASK_ITER_THREADED, use css_proc_iter\n");
> +			return -EINVAL;
> +		}

I think here additionally, need to check that R3 is a scalar, otherwise
mark_chain_precision() will hit WARNING.

Instead of tnum_equals_const(), we can do:
if (!bpf_register_is_null(&cur_regs(env)[BPF_REG_3])) {

After fixing that, you can add:

Acked-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>

> +		/* the check relied on the value, keep pruning from losing it */
> +		err =3D mark_chain_precision(env, BPF_REG_3);
> +		if (err)
> +			return err;
> +	}
>
> [...]

