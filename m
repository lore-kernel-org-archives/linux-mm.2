Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12839606A321
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 22:08:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIvJfBpc
Received: by kanga.kvack.org (Postfix)
	id 212276B05BD; Wed, 16 Dec 2026 17:08:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E9686B05BF; Wed, 16 Dec 2026 17:08:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FF916B05C2; Wed, 16 Dec 2026 17:08:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id D95266B05BD
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:08:20 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 2B352C0128
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:08:20 +0000 (UTC)
X-FDA: 85551235560.12.F02EFB8
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5FE5540002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 22:08:18 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rIvJfBpc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.221.176 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797458898;
	b=sDf0WZeD8N/FfgNkKo9ENQcl4Pijrgh04JGLo+uNmS1rH/Ro0b6zntZhqpujeVeRwbdIOc
	vwX5bspMDmm+EqH5GpzQV5q2Li0pKcQfbHPxGe9ycWzVKnh0eKDMBwh+UeD0imSX/8jvaC
	A86yh3OB9xy5CM8qfEmwZ6tOfvuuCr0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797458898;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
	b=govi6ic8Tyh4aJshqDliggVgUpi0ABA1g7TnW14MdqacXibGdGH1TBez7inNRftWV8nDM2
	UuGKUxYbY+tpp+yj2EyqzYApqXibxGKXozTpB5PzNnPTFpnS/DNQ10rQ52vVjcMLUJ9rEN
	409tubid6fjOln2H7kaKJfT7+tl3mm4=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=rIvJfBpc;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of alexei.starovoitov@gmail.com designates 209.85.221.176 as permitted sender) smtp.mailfrom=alexei.starovoitov@gmail.com
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f046d57d99so18749e0c.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 14:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458897; x=1798063697; darn=kvack.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=rIvJfBpcfKPhDnSuFdyRrg4lwvPfFdOLjzwtp3UVFzXo5K0wTXz3fY/bBYAVExI48h
         V433sYOARL0FYVvGbCd/N1E3/5rAya7hDVxZwUSbsM0E3AGEgF0Tx4vHTp6d3NJLoW0P
         QKGN+BeAg5wytjfRArj/dt6h2/Q0f6t2O8ZR+z/Ag0pa/mFvj3GizwNIo93is7SvpQmX
         qCKSOyHH38aHRJWJgl3KuL8lldAACyKUwOKZIYv7IlRMuj9qR9nMInlHGDqgaBKzn8zi
         AkrMzqMZuqz8WHP+2bg7FlxqwAnjQiytBrk2Z3t4DXB8pjAagIyKITtTwLu29S20OGWo
         oFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458897; x=1798063697;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsFdoj955IZxsDsV/aAG/wwCkg50KqFq3lXFdkk4lps=;
        b=QK5fwqjGBcMOKV3dj3/i2fCf2ZMVjRMhXH/tvMpMrxV+PnLGKMDYFAQXU67XQBViz6
         U0XYQ9OWGz7Euz+w7grVYYaSW9EDe2GHDT95/NW2uFZObLEw+kbKNwNJpR/JoKWSUkQs
         St+swUKo3ceBDho/V81+XaZfjM2jgkBjFy4YTOZSzMZM38k7ZTr/FvQMvWaqbTvfc11t
         /0KvY69MI5NLcXKeXpT1I4g3aoy2UIuwE8v2u1zMA56RZ5r8RO7SgttXHOk9eF7ts3Pg
         KxaA/48UzrMwdsy0QGNK5ml6CCVv91FAfVUuP/UO2oahy73UcPKc41RJ31hs4ANZKt1Y
         6s0A==
X-Forwarded-Encrypted: i=1; AL+hErEkAJotwZMW+C9DAyDeK6/5zkqRpU3qRbD6gL6kCCxssbd+t0sLJX7f6dRAIsMHbCoJIKv37Myqsg==@kvack.org
X-Gm-Message-State: AB4q+uF+CddYI6AZmwdqv85f6k807zLUXO9BjtDGCqb1+gKRikOqlIFd
	HeV+gdI5fDOsuLOlPr4+FZWp4P/HOoRyN0B9+LS8956tLUKxzZeVDZuO
X-Gm-Gg: AZFdTZfuBpObtQ2LTnCbRp25K3s5HuyIBuItJ9eJX2sLyXe6BrLpxxGVI2n1uJcpdAA
	sksPX+Aw96yegwgr//nbRYV40fsH6Z7zQJandpXlMXnhrtQNEGbwVC/Ax7btBvDLtbTG46/5+vm
	DbXprl99jvUeHgWmjWf6S1wiKq+V5svBw5aJYGLLpxrOw9ctmZAq8Gp4xJScDtfsFJZvwebiLfB
	T+b7MneK3Az8g/3KzXU9byXo1KqBrZFpDbnUJj5oAi4OUMRAZ6YXMUaSmzHErIkUZGkNPgBW9ln
	9f8mqNWv3gS4d9Q4xP9McfjyaB4WIVHSugEO8jcPKJ6+dV7uLy9lILyb+jqIWlkUKTXDUkqYxRi
	N0FDiYTga5vHKyob/KH6ggPIlvOKZa7JTUaBi9/4hm7ReG4cAPzId/024IgNHwIoqQ3AfL0v79U
	RswImt8wpj/B9Na/VgWp7fiblRQgJ9wHEOosyXQfivVHExPT1xyJey9oJAPXyWwFb22q/sOMF+I
	rBFl9An9vPp2qFcR79xOFGlJSl5Ty2F2WCxOov1pFzYnv6IvlqJ/MWkWIHwxyG5CbyDlNll03yU
	AzCGMXSRYTDvs7wrc9h86hGJT4+FLTRSqB2bW603atk3n/FqOhoBmyZ7wu4Q2UK7ChFrLwwLOUR
	kRLIOZfSIlBu3O1ehPWD4M5nWi9/hAAvLQ6TB90t2rhDhnIb2vpu2nSePSKIXz5v8X4NouDmSh7
	tk
X-Received: by 2002:a05:6122:1c84:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f1ab6d506bmr2248340e0c.20.1797458896949;
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b013fbsm1766006e0c.8.2026.12.16.14.08.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:08:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 14:08:13 -0800
Message-Id: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
To: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <oleg@redhat.com>,
 <peterz@infradead.org>, <ljs@kernel.org>, <jannh@google.com>
Cc: <eddyz87@gmail.com>, <memxor@gmail.com>, <mhiramat@kernel.org>,
 <jolsa@kernel.org>, <akpm@linux-foundation.org>, <liam@infradead.org>,
 <surenb@google.com>, <david@kernel.org>, <vbabka@kernel.org>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <gourry@gourry.net>,
 <martin.kelly@crowdstrike.com>, <andrey.grodzovsky@crowdstrike.com>,
 <linux-open-source@crowdstrike.com>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261216034126.786115-1-jp.kobryn@linux.dev>
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: wf963mipu7gthbarxzw6tddr6pexek4u
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5FE5540002
X-HE-Tag: 1797458898-346011
X-HE-Meta: U2FsdGVkX19yIKejzFJZ2fuJfQTb/9+t7qJw2bs1CDmRfU5W48qPjDS6r+90yo1TBvD14LTWykLJaS6H0OPEcL89CLYXfV10ZmgFUREDJO7oocKjTHxMb5jsU952MlcXk+tun4JJOj9OK+tsDrUeR4RNZNpvEDbcnC1i3d5vIVvmVvV+BZTcY28767gvvO4olSxtI6Mo5oSZFgDSTQw2cKsFj0sfk6uNoH2lIh+b8uq8CmEg6LCp3lcB8Iq/rfPQh+Tv9J/CGRmnyjeDnW0l2sWWb51+52h/fiJNwn5KFgn0ZY8sKmDbZzC6gQ52k1SNk5TGHKzGbK0K0AaW/5xtjmsOGeP9M4ZesIRY5/PkzRlY1GcJtw5cFQ19hokG54JBSAW6V1XLH4g3f66Bjrbk3xq09DU1YVS++EIpcVSdc49hxkp8fEPoHnMvWlzt6G/bhHrgv5G3LV4ES7LVIrqACjLW3GvHndeOZIJYHAUvopWqxkGOmb2RHQeaO+AaCYzdfW32jMC4ETG9V1zMy6zbqaAL4i6oRb7qOUtrTjiAB9OUYPWS67AX3WqZCnoLYlxTD9omXFwvRse6Wywnh2o/3vEytE/Y8FJjFk0wS5n3h5DiLAVJenJB0+EKbB97sJQZePGjc2FwpRtSVpJbtLpgZfYdaT7IiYn7G/rk+ynwU3WRp/CFLAcmkHPFtHPcvx6cHaqiV6midTQu5N1Lkc8gofbgOMaVOUzWgOjJ97cZQIscv5+WtACU/eZ0P08GDUHAO+7IFlXoLxkNHAG/jlNFyfOPOS6bK0kneL62KU1RF93Hvt8pf4Kv08cbu3mSzrfv6qd0XEIMvM0MaruQWaYKkVyM4OgJUjjKdIWpz+Wd98PgVGmoMg3ykAiIVb95VdrDqmUJhuZpaJU02Mx0ldwPsbc6Pvw5loNbKWaC3E0/qGQeOOFiSRd8uNiWnotulmT5YcZPEbAffILx3eVX/92
 m7T4tuqI
 fCQ+75raMPDerdiilvXBc80+c24HZxLU5PSJ/BjFTcqZlc3ExQON8BXd/6ndBNee6GQLdpK+u7a3XDXk25n+N1XX+6kcrh9G98hqoFQZLwwND5nSgdBml8d29GuFaGbCS5txr8YDEHdbYrjk41bFFsBbbgEDPqWOJDT9nR3ktCYC9KB231zuirpcaS7bfSHpVZ+6hzg72YbwEGEKs10uh6qy8ufzkjQ7PH+oX7VXoODidEjNerSn2BXLjj5dP9t0M4GKhT3opIiuzoaI9wB51Bzt3CQrFCC0QiNEEtKq0yrmXcOJ9oleeRYv3bcHv4ZUqly6glGlnVNCzGyLu43e1bE5295d1CFo11SoRxtSDtTXi8Oj4vx7H0HPupNspP/8TDued2PDAt7K0hEMIX0DBo6pPK4Jm0KKkAi7s9IRjy9PD8IgbKVdPTpS1PW9N5J7x8B46lEv4U/Df9+bwI41mpIPMaqoTZUBL+6Rx8sKviS1Iba7UJdVZkV8ytqWNeEBXsx9WQ0ZlJhn/28xj8mUCbILqnT91UfKpxyB+ezdipL/d2SVEctEKcbb4IlW4bE/owKyQ2B4AFQWour8OPSrrHqVJHFXEw9TNlD8EynmKx6rkbW+F/2TwcDPb04OYtaTquG16A8Ny4hEyaLrm0rgQF+FIENSD1wXnG92uoBwdH2u7l2s5AG6b+yg9fm9V6uQKRSUhn7Ql/WguhQYYMeR+y3eFSGcAQuOh63MD7lTIFXIdiVPdBpqyEO0DVBmg2RAoDS8JYHRUYIhQ4iLrYZr1mF+uLs+g7a2LSZJn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
> I can rebase onto another tree if preferred.

Once you respin the patches 1-3 should probably go via tip tree.
Later selftest/bpf can be applied via bpf-next.

