Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BFBF606A325
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 21:33:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iRBi+IbB
Received: by kanga.kvack.org (Postfix)
	id 856EC6B00EF; Fri, 11 Dec 2026 16:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7E0966B05B3; Fri, 11 Dec 2026 16:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 682876B05B4; Fri, 11 Dec 2026 16:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id E8FC76B00EF
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:33:08 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 14208A0BE0
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:33:08 +0000 (UTC)
X-FDA: 85533002856.21.374E7BC
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	by imf07.hostedemail.com (Postfix) with ESMTP id 245CD40011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 21:33:06 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iRBi+IbB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of bgardon@google.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=bgardon@google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797024786;
	b=t7M4O+dEv6Hi9B+Pc70ZQgjAGBpyl3pBJ6Kwg/iCx0XyfZQMkC/G5IDEt10cXccg2Ymmxx
	5ts7mcoHueuXknFo9R+qqAJoryFZP7jHubf2SXxIGL2S+As0QRRdHPLhBS5BR7TrtSrLjT
	YSKvc1KgbRlOzcH/9Jst4sRiTphUswI=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797024786;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
	b=p7jaNJdNRWu4r4p5C7g2jIkc3sgfV+bfCKA+cD8y7WPs9/VeC3h33SBx7I1wBWC3FT7xXq
	3/62QBEPoKxl6fK8F22DZF049by8+03STutvt9BLkApVMvYaS9Dt25d68ngq+1DDdA5Ujf
	Fy/8jO2JjJDD/V89D07ya568tpcQa1I=
ARC-Authentication-Results: i=2;
	imf07.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=iRBi+IbB;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf07.hostedemail.com: domain of bgardon@google.com designates 209.85.221.54 as permitted sender) smtp.mailfrom=bgardon@google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so913338f8f.3
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 13:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797024785; cv=none;
        d=google.com; s=arc-20260327;
        b=CnTmYD3AcYc90/WB9rT1pUc0CO+d2qW4NDIddQO3BfRZ1ICb/JtOwvTZKEOuz0MYfn
         fqXmU4ZqTv7GWYTvMjoNZ5SQPUp+Ln1hgE5cDGHViaFvuyAvxxMajbenkcnXmhsuDlrG
         oiapva/cxCieoA/USgQylT50EfBd5V0nCitjfIVCr4RmCH31KZfn6CGX3JawHTkFA8Cc
         gRbK+dveaEaQR7P2Wr8+NHs9vjRx3QiHUYrW4nuqzZO/jO64VSoZCRLQMA32oTWeB9+U
         LJUe9SOlrc5E36glm3Hx/e8q0VWt7K59QNH0mJp4T14d9uZOfunpsxV0KXXlNLgPpDmE
         tNPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        fh=3Tf8Smxl0Wl4mF5qxttShVnTcmElcFqeCU+FF5TRoTg=;
        b=q5jPWSVLHVkR5XfIqlwphURHwBiSmvIUxSzx2ocDoPfRdfNd37uAsVIp5krO8QmSVb
         KZJs06KlWOFuO9pYzx6YsiiKduMP47JFBL39YFnEcH9qjo9+u8jgXoHqqbfa2FKV3YAx
         dnwFZaxwT6PDNlVaAY0yvUPPRGLyMvrnXslouR4B2DYl4kPUw6EQwlTXDN6ugbmR4vL4
         kyaDESRS72nJiPw6TA41CdQwrUa9nKzGa75thE0WBgJM5h7LLBZPTMLJyzy+EjHyAvDb
         BpQwJzwPzmquEGHDOt61KN0BeR4ERGvEYTfoza15RZkF44GF7gvzDpGuRZhEkiQ4gwJ6
         IOPw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024785; x=1797629585; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=iRBi+IbBJzj5Nb99iN+chLq6c+k4dFUQwe1K0PQznxmYGrC+sc90JBhVAVlZzvtj2o
         9hyDjbGGXCUF5ATdR8HmTegIGbHxjGjrrLsAs6FqYapziW6UHXpy68tD9ssAi74bfb75
         YIu2oa5eDpzg4xlJ/fpKhoy2V46323HmofQCa9LrMbUcQMmXLApeOeblHYwKoaRpqcw3
         Gm7iz5EEsPQA+3aoUFWoZYMv3bGiTpMNPKG+zl3z2hJtq6vEPItsQzoDK5uzEsWnYSKK
         YrKFIw/B8G5Jem/BZGDgKg5RUZ6Albt9VDk7dVXMSJgeQciCDJpsH1rLdcfsqNTNmylh
         WNRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024785; x=1797629585;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTtmzRi+145HU7bY7Fy8B4tomoPNnqNltjzpfpjTkRg=;
        b=pK5P7+DppwlO51AKL+6FirhnkfdUjZEUJpQ3G9jHqSf4zyWtcRlfA4zz9k4ggHm2Jo
         eiACN+xqZ8h7zzxcMUdMUhDavgT+Y74yhQRVS8SO5d6xnyPgxREg7uI2nWkO1nsWCTZj
         s6eByEKLo7xwlratN1Ahid3ZR8nd18OLGKVC37muEhIe6xGMxxtlEJCitiA2/5JpLoIG
         ml/ePugsk8sv5mSOd+/jDOn3nB42WVKUJQW+crxix3TDNeqb+LodIoh1nx61yhzBoRc6
         PnZ5bgJ1gZF2Xr0nQxX462IwyM58b+upNbzUmJcGT6loFstzpW23lq59SeXLT/Df0L1h
         bL0Q==
X-Forwarded-Encrypted: i=1; AL+hErH/Kkj4srNXRiKpB5qwEbE+k523I8rDBOXbACltKBcjkSh8AI6IWEp0MBeu47nNtIToMrjRdDWRlg==@kvack.org
X-Gm-Message-State: AB4q+uFz6XWlpl2hIiO5Gmzj6tPAglflRVgr1DX3kN1VZmh4Z4HXHYTc
	txHfYL+yU711SvoEBzRujv871Mm4K6h+vJLqzYRCi4ZSrisKlybBN76zQtKlZuHgucRyF+AS7nC
	+CYF2MZx7hJWH2DoJSOuDzCuAkP9H6uOSGfO4//H+
X-Gm-Gg: AZFdTZfke+d7NyYDkzJH8TNTMfpuwl56FceDnBkvZgWyQ6bB/OSjx30tJO5TI4z8/+/
	OBndYaxf8ygCeOhI8h5Q9khQpRlN5ZrL+3S/wgCzJOR7aiEeAUbxEa6nX/rht1Bn/AsKpgFwWSX
	eukFsm/OWgrAugSg1nCgOaQe/F2oHj8TIdaMfdk3qRVoURXBdue4Pb276YtOEeiZNR6rYW9TDSQ
	P6j5G1Zv1eme3m+pJs8Hr9jyNTPqiLJcWbLDwi64ivkdyU4f7xsAURlggivWYilb5mryFhyUwe5
	w1FafzKrZI+BTg25RsVK4QPniHZRwQMyOTyWOGKwX7AkL2Uw7GiC/wEB89YlWYm+06TuGPLJz10
	VGCN+VMaj8NQGvOs5b+rNGQQKKkNydP+GDT/vw9388FlufaLn0ewtAWraWm0=
X-Received: by 2002:a05:6000:4a16:b0:4c6:e973:cf27 with SMTP id
 ffacd0b85a97d-4e33e9768a8mr6894033f8f.35.1797024784184; Fri, 11 Dec 2026
 13:33:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com> <DNGS5BHFVOCI.3MUJ9QDFC4NVE@gmail.com>
 <CANgfPd85VR3FzhhVPk37C0bo7LKysLOCNMU4sO6DHBBzisGKNg@mail.gmail.com> <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
In-Reply-To: <DNI70OZ3KVNY.3POOM468KFCKI@gmail.com>
From: Ben Gardon <bgardon@google.com>
Date: Fri, 11 Dec 2026 13:32:53 -0800
X-Gm-Features: Aa3M54o2Thpo1Uz6vJAK1jdV1kd_KiNxuBGBg8-X7dvNGamZuD7jQL-XXd1qLao
Message-ID: <CANgfPd_tK9B612LuPzASVa4EobadbAgRTW=9dUkOH7hpxUHLeA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v5 00/13] mm: BPF OOM
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: chris@chrisdown.name, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspam-User:
X-Rspamd-Queue-Id: 245CD40011
X-Rspamd-Server: rspam03
X-Stat-Signature: sc3ngd5kho6u65seqzo7h5kdpuq1can1
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797024785-387711
X-HE-Meta: U2FsdGVkX19KR8ta03GbP5s5BkTS66gsP6e74SWTdBw67B9L2ScsvvcrySp+kpJFk1Cp2o7pVeQZpGXn/FifDX94s3xHTlHpMmJPDgqovqOQoeg3I0Igkt07IThGz/QOTSvcT8kHWP6SOwH6LQ/6BwmcT2LvOSme90oB1NqjaHKgj/y7EpCQqq7mJ4lIAz7UoHyX2MbTFOTwHRE/QnH2Tbb2RW7BJbtgGABji8lRggqkRkcB8u9xUfVxAWzaTK3rNg2a44cULNKQ3v9mO8oYwgDXHUtwsH96X6KCgCJZaqCbLuoQfO0dRsI+mb27Lx30DDzVBkP22gSmv+cH5y9jhfXN2pfpdyJoMlE4mI+lVVS2Mj2VM2DS9n8NQeZMSz/u+Ne8Togd3fzu+qTtp6ycxhoqCjtGTnEpBw30sZqsELInsZkRhVjwh4izhDV++S0sfTJj8mWGsN8ghdHjCNGvLtNVjKh95VkWEBPzlp6W+aJej1ZTtEXl8FWSrhbkfHpV3b83uy8BzAjTmBvHa21bb/dM0/2MKysSNQXfaBVfdChJNpblU4mk8evi0pu24VdxY+pCtEVyTEaQ0j4iVmQ7mNCiiyl5bxeg+Noit8maONnDSMDxmGHF5f6dXT20RSvzcHONTd7Rejo8ZmoTMLoiVA+0bHaDohJY6TR5xmB8VawH1P2wqEo+XlhUz1z2C7H36bZDg0h+juc0xMrjwolsS+VTW/wUzuffW6+AF+lhR/NOHeKT2kEXpw9jsjMqvLm6S0N8XwvRsY13+7drA+97ESEU1ukSrvLUj5F4Qkn4dwIsPjhcNV7k5/P/yqfaZKtZhF1TbjTuV5nnMllw+XBpuzOOCqXZ1NoE+pA3Oxk5QfdSSJUC+S+oR2lNJbWz8E7eIut00JNXueo25HzlMaYypOWjxr+mXX5yLaqZjJMCnyvg6kceaDApSIzCxyO8Rf1it2d52DnNcDg5DgIApvZ
 eRGyHj2w
 BsewlM+Sz+Khh/9rG0n2ROiM9s43MpE6S5nb0YAvVFgsHShCGjhrtOk5F+zQIci4/71S+ZK3u0ZkDbl1cFaxIzoDEISsFC9kpzOIb3zOPazUYxPLWSlLhi2+VOP89JAS/Y/ulRuRf7XoAK2mBGbNRHEllDGLAtE6eJSm6KU4yx7ea7AaDdX++3z50dQBNIcaG4FZ0VFAsnd7G1NPubxUXb5ce5c+pbpVmEgYJqo9MnANbZ4ZA6gjzcfleR75FdlGE/LeUUU8+0Y9VYvJi1UkO5oLV/Zh7nNH3hORrHXxXaZQfagkpGhOshuG+rtJQOFShFqUzigJ13GweS0Xt7OG8giRXtd36kCahEqJv1vke3rxDXTtbndv2kfPNFipsZ4PjtXg35nLJUmMQ+Bereo+aIb3Ba1Kv9oLJvziVHVAXqlq2K2QGGEpctxV2FWfK8jVYWOraVXciJzySL0kTSt+IWDRc97cYLAu/iki6XxTzntkvWvDa68+KrftSnnshTXxdeDBOMhSrnHsmR7D7glwOZ2CokxiyLkG3XuTpzcjAEjp1uK3EFA7pUlJHm2nAToR/UPtA5RGNnUCOBaY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 12:41=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Fri, Dec 11, 2026 at 11:31 AM Ben Gardon <bgardon@google.com> wrote:
> > Is ManagedOOMPreference the primary usecase you care about? I ask
> > because I want to understand how you envision this being used, given
> > that the policy in this series is invoked reactively in response to a
> > kernel OOM versus in response to PSI or some other system. (Though
> > such triggers could certainly be added in a subsequent series.)
>
> It was an example.
> What I sense between the lines in your response that you want to land
> infrastructure first and truly useful bpf_oom is a follow up ?
> I think we need both from the day one.
> Production worthy bpf_oom will give high confidence that kernel side
> struct-ops are solid.
> I want that bpf_oom to continue being developed in the tree
> after it lands.

I was mostly trying to break things up to make them more reviewable,
but your desire for it to be actually useful from the get-go is very
understandable.
I'll remerge the series. It'll wind up being quite long, but certainly
more useful.

>
> > I'm somewhat inclined to only handle the ManagedOOMPreference
> > initially, and add the pgscan_delta stuff in a later commit running
> > proactively off PSI hooks or a timer. WDYT?
>
> I don't quite get why you want to push pgscan_delta to later.
> It doesn't sound complicated reading your discussion with Chris...

Probably it will just be a separate patch.

> But I'm ok with delaying it, but, again, bpf_oom needs to production
> worthy. Something you're proud of. Something you would recommend
> people run in production. Maybe for one specific case,
> but it needs to be real and thought through.
>
> > I'm nervous to take on the potential maintenance / compatibility
> > overhead of claiming parity with or, similarity to, systemd oomd.  Is
> > that valuable or would calling this just managed_oom_preference_policy
> > be adequate initially?
>
> Similarity is valuable imo. People already know how systemd-oomd picks
> a victim. No need to promise parity.

Ack. I did like the ability for folks to use existing configs.

>

