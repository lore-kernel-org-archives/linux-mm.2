Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0E56606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 00:09:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=Q47mJUV6
Received: by kanga.kvack.org (Postfix)
	id 9A8356B060F; Tue,  1 Dec 2026 19:09:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97F7F6B0613; Tue,  1 Dec 2026 19:09:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 896926B0621; Tue,  1 Dec 2026 19:09:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 11B796B060F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 19:09:21 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 186B31C17EC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:09:20 +0000 (UTC)
X-FDA: 85497108480.23.85450DA
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	by imf04.hostedemail.com (Postfix) with ESMTP id 13CE340006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 00:09:17 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=Q47mJUV6;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of paul@paul-moore.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=paul@paul-moore.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796170158;
	b=wuad3Uk3/LrAVjM1X/2hTCaYNdE3oY7XCUVZhBfdgjhVQ3NS2ZVr/I45hDba2gt7LKQ3pQ
	MN2JuvqhDGzYMMfn8Q7fMxATT/yJTmafqOVFGdxXMreYC7HZBRrD/4QJ4pzZMpNG6sTQ85
	O4+SrnjnfWfnQM7AW/LDmTyVch8yLpw=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796170158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
	b=ATNyTDR94v+SPKEHU+/Akybvb4JQWfzfqWThfm+BMwq+DjQodvOW2YriV4EMoOaEFiw9QN
	yEDehjDm+0BBOVl98e2CmSEvGfsslpqG9YY7JWT4+b95q1FeoEoX6MUeq5G1RjK8iC9wMr
	A1YoAUhlcIKaRGS1ZjpnLFKQajC7LBA=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=paul-moore.com header.s=google header.b=Q47mJUV6;
	dmarc=pass (policy=none) header.from=paul-moore.com;
	arc=pass ("google.com:s=arc-20260327:i=1");
	spf=pass (imf04.hostedemail.com: domain of paul@paul-moore.com designates 209.85.216.53 as permitted sender) smtp.mailfrom=paul@paul-moore.com
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso6041460a91.3
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 16:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796170157; cv=none;
        d=google.com; s=arc-20260327;
        b=dyDU3JbcmcEbEQRRjVeONEXWQkYcdEaB45MFpHYJ1PYcPGws8o8bg5m2Jkw31rjzAO
         8G9vJWMtthfDl/jeBwhQwY6pdKB71C12i/yyx1HU8knZDp6SSr1e5oeqDeeZUe+JsoeO
         0Ny1+bT/PD+nDh+7ve4UKWexnEAcFSav1CU/CBVOt8x55yOxoWPBrFKR37p1VfM/ds2y
         FKR3hkWqNjOYO60x5PPRydLLB5tl2qbY5BSqgjsMqE+8TUtIHymL9ttcRO0qzMAepWez
         zsiHDul//ujaBxsAxzqLPbrE5vhlSpmyUVQ//uO1laYPnjWKpvpnamiL74zxbZDXv+Mq
         fBaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        fh=bX81BOOuUrHXrk1rGJWM+Uxoq11k2hRfQvUenVjx6gk=;
        b=hB4cAdtTo40JBUJ1Im9RFVaAgGBaNM86MLDTmsKAzF5aNL2ivWptxE8dLMn+YN9MCH
         +qglFU29RUI4fET/LnJV8dPUnQyvDhYmhRgY/NKSfN7iL5P+yD9gbsuo/89VT8rpQ1/n
         PkEf5o/8kAspepaTVf2nwnpX6BtLfjsxMejnfCTb/xZmdTj1nBxts9ggpLmDVK5UtoZB
         0U+YLGnPMdXsWqhmRlduUeB1JzjJc351Gje8ivpi1miuH6e/LMbQkCi7sxZq1KZOeUD/
         Y6TzGk5vzX5xWPxWjp1PJXmGtBan+AvbVw7vixe8/vVb70bLxJ652Ey45Meii2SxiSTK
         HURw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796170157; x=1796774957; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=Q47mJUV62yVaoKJpWm90T9iE5Y70fRWpbhrBbNVr/b5CBqLVDg44KpozWBuDqjaHt2
         GHpZ3QCK2P0zXv7ju1QEq1pnLB1N93J/8DtVuP3K/+HEhhPZif/HCFrS18ae88JQR5H8
         vGOzG1A8j5518fi/0DzNPRBBD2255SkZnVL6TmrVS0fbQMKwGw/XuyZPNmel+MK3EkDU
         zsVqLcn65sZ+JWZ/xrywiw0rLIli4pzZthHZ+1jzzsT/iIZZhDGGObhGklsHSRcJR2Ul
         z8ySvz6zLa++L8B/MY2tXI92hXWVx3yEVO74k+Ec6d4HrWmyBHWfVnGzQClCnFZGp7Jm
         h/TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170157; x=1796774957;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tYlmG2KVRLZA32xZtGQKeGgYxS5YCGPaEhVANvV+u6o=;
        b=KBcafj4Gsd27CDwJ3yBpeez4p5tTKe5gTUUBjgkm6s7JOWR3/8t+BTMgnQ82cRTThl
         unWCv8iCLILeEglvzWZPqmlsOa83SvNMwzDmJDAQJwx8/QsxAhZOn4UrNe6oJTwa0bgd
         5EOOgJxZt+OUa3pVfv1espE4NXNg7G67EDnZtOyv/YNzVpT/VAnWvJx+V/12s8gm9hTH
         gvzJf5TPFAvPiuv4Jl7yOb0fvKlExgDvcsnXwdsmqM4r7zuuTGl4NddqT3IuVLYXKAuS
         jm+JnbGjedCsc6JTPi4+mZIxu9FRF/1KJvV4QxGjQ4K+QlvX/cPS5BGsD1GsUoYzNu7k
         hLZg==
X-Forwarded-Encrypted: i=1; AL+hErG8bnQilAVOJC57uZuP8LPvDkZGHQ1omvsczVjPBdBCKyef17ieCqTCav5RhAYYAyGeE5qc3slbbw==@kvack.org
X-Gm-Message-State: APuU4Z/lbtRPCWUM1lBJmbpGLH4yo0Qj4V9tFglvc4jx3/+H66MUMVoo
	bN3j1qdvIMJ6FMbAs9FCR5jpnAMScgCSAYvv5rjrjlEO5izz0E46zVFm4X2ayL8W7J14iOdTc1D
	L4R8CSs95d5OQ1zuScY7dS/LSbGQAb2qjjtpEvY/t
X-Gm-Gg: AZFdTZd3Flvy1r+KxY4NYOX+xECCAnpVcX9EWBNYJex3AGqJ8+B+jp0bqSgz7AkISk0
	AaZRnR5FtEt9zmSUnBqCWdsG72BDistYwiSim/n3qy9nmOuNRFFamuA3jFhCCBmQruTvANdiTBZ
	m/SIb+En8YwOZ0uNLuOiGYQiojUNVvz4DqlaUcvmn79/ZcaAAKnxh/uUZpzZObedRCfHAB+4HuP
	CV1C/2QaIgfxUaW9NO7UvARYZVYfmmzWXSEfoqUyONtuOsQG14gUR7PVqu/7y8sO7OS1lH6qPBw
	+QL9QmxyliytL1AEoU95XjCgeesmE10GXtVnJh/obOUvqmcjEivheva5C0E3MsXKaZgZYtEplMG
	ZIOgKXwOj6xZOVP/+/34tJJPTO1AVwNe1H7v7q9e7pvBhDJd0uI7rfnG5BKkaySgneL4Is1sE7l
	PhXr5BSL34hqi6uA==
X-Received: by 2002:a17:90b:4b85:b0:3b0:96b4:ceb7 with SMTP id
 98e67ed59e1d1-3b41c7c2384mr39523306a91.8.1796170156684; Tue, 01 Dec 2026
 16:09:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124-work-exec-update_lock-v1-11-e489035395b8@kernel.org> <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
In-Reply-To: <cd715ed46deb14d0a7becc6defb029b6862024758c2392d1cd203e806446fdca@mail.kernel.org>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 1 Dec 2026 19:09:05 -0500
X-Gm-Features: Aa3M54qyPay8QCCB4uzKqa9VeProNDBx1Y_Jb57-rotGOC3Czujre5K1kYLbi_A
Message-ID: <CAHC9VhRzqXoZfVV63Feag1h6qG+m69+HHXV_8DKbXP29OP+mkw@mail.gmail.com>
Subject: Re: [PATCH RFC 11/19] selinux: revalidate inherited files before
 taking exec_update_lock
To: brauner@kernel.org
Cc: bot+bpf-ci@kernel.org, jannh@google.com, torvalds@linux-foundation.org, 
	linux-fsdevel@vger.kernel.org, acme@kernel.org, 
	linux-perf-users@vger.kernel.org, bpf@vger.kernel.org, 
	selinux@vger.kernel.org, kees@kernel.org, linux-mm@kvack.org, 
	linux-security-module@vger.kernel.org, apparmor@lists.ubuntu.com, 
	david@kernel.org, stable@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
	daniel@iogearbox.net, martin.lau@kernel.org, eddyz87@gmail.com, 
	yonghong.song@linux.dev, mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 183ae1dx7wfg4jr1mud8askhyzu9d5n9
X-Rspamd-Server: rspam03
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 13CE340006
X-HE-Tag: 1796170157-205797
X-HE-Meta: U2FsdGVkX1+v4MIyN5dSio42wYPX/eZQbGtIbtuI9VdPqtdgYoX5i2WNDjWO1bbk3GjZkZ0ZC15Xp5bYubSFEPBCBlRXrKabBRenBu3N9qVs0HGTXc7Qq/9pubOIqbVSPcxpOmQeHl4GOFhOjm9ag3uhkUKHEdvwPiRoFpDjpm9ycL4Fu7orWT5owmJDYa77It45csz9mJTyRba6J+JynS4+AHKCp7ALq8NPAWa2MUSd5R0u9/0A5EjD4/DUQ5Y3vauQUOS4IV8qG84QlRodUNHzYsCT0EEhVtY6klDmfuee4WUS/MnD65sTGUhoz1CRZdGvuIkVdq+sR1IcFpGzbko6BwfoDflUWzUzJ4hXFrrmVLrNhrBgAWcJ5YXLnFXkOnQdmWDdlpuZUghFnBZPCfLH8yDUeEvIS31HDYcY97kDTr+An1MZvOdtD00Qzr+B3nmcc+6YhOW43NZmNhEnspvDWtG0GEH08IpH0+L990om8JT5NPcCU92IDcc+VDSY5ll1Mn/pqhzMpyPszVUHnllBBy/wtysJkq74rzpP2ajAGKnwYFvxR9rqal0uswctLSUReXiq4aR0/SwG1em1Vi99huYeoAYswz+XBpA9YLS8uARsk1C6v8xFHDvdeqlW8aPPxU3YFqdTgkkkaT/lxrGlA6Hoh0QGDxW3eF28XhPK98vajdDh/aO88L4uT2TK488OFifopdBU2YMezBwjYW/V/pPKzDSOyqEaHHW5IGWmmevDr9uIHALX7ustHITwdHq1e/MDLIhblNqNI5zhw9TPVJda+XKfEtr+nqCEMzQNUxkd04x+ov5VgJee3U6MlTy/f/e+35INWK6Kpjm122LWceiVh+l/cDxpJa31MmGFhXB74waj8gF8AEAsvjjUELjXpdZ4F370p67Wl4W0medjse9hBYUUpGMJvfa1pW5C3e/3zGvocmssfkvd82yW2UKNUHjwNm08D0y5kYV
 ueaanh5V
 dGELR+GpR1oGrXdDh2gUZMJjPVef/IQNKdLGOaZUSGvS90dRnvcDCzlFf7jTibahcKIgWqXbMhJhDg5MHRPBDghs2mMsrZilY5SP7aAmoFFhHEOpvv5P05dK9vYg6fPElo3UDSzwdlADqeRrt9MxqQHHdlZM24qyaQ8Nb8dsIJOD5a44XSvC3MwllBNkhVRNrmL9oIL5Vn14jVIA7vFBr3brk3VSi95T07rQAfP1vjC2aqSw8j+Y1IJoxAX2HUzR5aILTB6WN9i1K/IoKjuxNMn9JWnK7+XTrAZiWXENMcLo5wViiAMfSG3LDhZvhMfbuuRy/BFdsdIyZTiOO9OmC28y4Uagaf/cM31muLD4UZuB0Vkg/1G0GO5xSBGmkNC5L6OjQk8GYXApevJ3XhyjgaUOlQm6/ssEdsrQskcBq4al/T6GeXC/oOjw86zY3db+7Z8EgcB2Acf2aPTLk5z1BrYd1lpAXNvVbuEIVVtfrw94wKbbGuTDDW3RHgWcV2rKvEcc3mOiWOpZx11mTEDWd51keEivCXJWFhJ4CebYP3n4ohdDe4XPS0+e3FA2Ik5fFtHMCYBSXf31HnXUBRvnctvTEVvblap/RYs2Np3sigEvrXjTAi+Q7F8rdJ5N4askT9/CTu4DoNSX+c34EiN6ymJ0cTvJxDb9kRHznH27DPqU+mAX3Hbcx4QWng7vzggjlCQCSA0EbIcywnYlkJqxfanjvyK6Suo6blv2boZflfKNs8R8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 6:49=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > selinux: revalidate inherited files before taking exec_update_lock
>
> TL;DR: Moving flush_unauthorized_files() earlier changes the comm logged =
in
> SELinux AVC denials to the pre-exec name instead of the new program's; as=
ks
> whether that is intended and, if so, to note it in the commit message.
>
> > diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> > --- a/security/selinux/hooks.c
> > +++ b/security/selinux/hooks.c
>
> [ ... ]
>
> > +/*
> > + * Close files for which the new task SID is not authorized. Called be=
fore
> > + * exec_update_lock is taken as closing files may block in the filesys=
tem.
> > + */
> > +static void selinux_bprm_revalidate_files(const struct linux_binprm *b=
prm)
> > +{
> > +     const struct cred_security_struct *new_crsec =3D selinux_cred(bpr=
m->cred);
> > +
> > +     if (new_crsec->sid =3D=3D new_crsec->osid)
> > +             return;
> > +
> > +     flush_unauthorized_files(bprm->cred, current->files);
> > +}
>
> Moving this call changes what the resulting AVC denial records contain.
> Denials from flush_unauthorized_files() go through match_file() ->
> file_has_perm() -> avc_has_perm() and are formatted by
> dump_common_audit_data(), which logs the program name from current->comm:
>
>     audit_log_format(ab, " pid=3D%d comm=3D", task_tgid_nr(current));
>     audit_log_untrustedstring(ab, get_task_comm(comm, current));
>
> Previously this ran from selinux_bprm_committing_creds() in
> begin_new_exec(), after __set_task_comm(me, kbasename(bprm->filename), tr=
ue),
> so the record carried the new program's comm together with the new
> scontext.
>
> The new hook is called right after close_cloexec_files(), well before
> __set_task_comm(), so a denial for a revoked fd or controlling tty now
> reports the pre-exec comm (for a fork+exec, the parent's name such as "sh=
")
> while scontext is already the new domain.

While the "comm=3D" field in the audit record isn't a perfect tool, in
practice it proves to be rather useful and changing this behavior will
likely confuse users and admins.  We really need to make sure that
current->comm is set to the new value prior to calling into the new
LSM hook.

--=20
paul-moore.com

