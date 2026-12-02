Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AA91606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=q1AxVVe9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=4nrrLSb8
Received: by kanga.kvack.org (Postfix)
	id 9E0CC6B0670; Wed,  2 Dec 2026 05:09:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B8EB6B0681; Wed,  2 Dec 2026 05:09:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8596F6B0682; Wed,  2 Dec 2026 05:09:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 1F5A66B0670
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:09:45 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id AEAAD1A023D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:09:44 +0000 (UTC)
X-FDA: 85498621488.15.221FAD3
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	by imf16.hostedemail.com (Postfix) with ESMTP id 7963618000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:09:42 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=q1AxVVe9;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="4 nrrLSb";
	spf=pass (imf16.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.139 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796206182;
	b=mQa4GWPuWs2RqayHs778kt/5C/eHHPfBmd6a5sjjfowqDelqbqMz8C6DvrPH5nIjVt6Lxd
	Hj8h0m7BiniZqrtkqc40Om6NGyC8flph1EzHYNWAE0UOMDBITG+fFSyg6FXbLyVgLbX6aL
	iCRDhKL4B6FtQa+dLxALYFkaoYlJhps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206182;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=;
	b=Mq+IWoHPR4kza7AGp0GJPisbEFHwXJU6KATJEutG9zvN2nKfiumywWNAugiKD+fzh7U+Oy
	vNpa0SmugS5hslCWbLeudrUQZgM4c1C2MoGLgYdZErBc1az6UpVZ7zXduiTAMo+EBidFpA
	Q4BtuttRY2mNVLSWvOBJX0cIKsTa6lA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=q1AxVVe9;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="4 nrrLSb";
	spf=pass (imf16.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.139 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id A034213002F2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:09:41 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:09:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206164;
	 x=1796213364; bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=; b=
	q1AxVVe96BD84yYWLhMuFzeq3owkCMXr9VcNlPHtZHCAyqjlQ+x5M0fm6fRkjHwG
	Lix+ByxabW96UhZub+PPSeOZDCwJXDLYHi8wBKXrSKk4ctyMlg9m0Dxfxra4GZwr
	xhc0J6h8VDS/tW+BblAWgiFT07abjsB3wiNjyzKBp9upOdzp5jMf7qagnLwYF4Kd
	rpyq76TOLsHi68Ea92N1+mMRfWW2CAnItuotyXXIQGW10xZO4faSaAiiHVfBlmSE
	gWhOjVW8xK1J6CC0oAwr5xK+pqSB1WcQQc7gWS+FK2w6qWTJhqIijAXYEhjOtGsg
	rmj4UkRBPUaymqrgWG6LAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206164; x=
	1796213364; bh=t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=; b=4
	nrrLSb8YG6DOj91NwQRvbBSTCNAEjFwliNjgMIhE1RcL2Yjxm/yZKyi2eeGLMOBu
	JiL8fTZBmrvO4WSd7VCl0u+/y0DhI3hOOykGbhR4gDE2w/+Vd15+9HW2SLfvyVy/
	hAtSzzDiCFSvOUP4A+lwTkTg7fHkdd0sMpmsMZ0aXNSx41o3getsOdMPGlyBymi2
	DpJEdu2U1OBsG2q30mKnao1Gj8NBnOO1wgWS57DiBvS96r2P3QsirsWTs8fK4eXz
	dYNhryAftlzyD/ti6X07/se9WKSvZrpNcp/vcgPxJpfKa54CuXBcx2gA5bbX7Sr2
	fCStjXvOpSQmlGgiN5Hxg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206164; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:LkTcrm+2jVCIHrkJICi63ppX4LiMpZZgHxKKAYce4L+oZY4
	xM26FOxKLVb8twWoeuX/UmVW8LNq2q0FssPpDbLuzH12/4i94Pc+/S1VtdZRzr7a
	1MSn8nfKOKl1OmFsoHMSTUSDLhp6aZG2tOzsyIj+s46AvfTJ+uxg7kpxPLnFCg/9
	F5BJv2r0RDJlxddh1zlQmY+KiyCt9ViJWn7hs5w8fxEbI9QYTEp8zjtW7XhML3Yd
	oCfPXOe2RaaUsn1xeeZRxM6IXTZPyNYLBWNLcwjNiFZbq8Vf3Bz1EPZn2P5u6+db
	R/i49tNOW2DGw0F8e/xFAUJHde1/4c440muVFMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vHFkDsyOR2Dtyx900QW1K+N2WwfYHNQGAPKqmUM67Yc=:t8Z+wayOPQLbcJqw/Xu5g6iwLjLweFto9BLdkPPkuAc=;
X-ME-Sender: <xms:SO4Pa7VNBXoIw9BUtqO74Ani-Mapn3q_CNxy_ocbsmI8SleuMPTjRA>
    <xme:SO4Pa-aHfSxYwWCaCyValD9kkqVuGPcCy21XypWdP315y52zCaMS22ga2N6yZSMOf
    Dth2zyF2YwtTsfyY-BbbcOi_1y2OUKasee6Y3BgbhBngJeLv3rziSg>
X-ME-Proxy-Cause: dmFkZTEBPRQlQj8/NcTyATefviJLK1BJYUecF+iRjD1BWu8/0UZg+n1onK3kCGwZcErm6V
    1MshAAKDexuFfSER3N8v6phyiKEJEb3JtSfLGS5Dq6YewMmj3ci7wOm8Ji+Cao6/qgJLBS
    XCcIKR3rS2chL3oVS2BwXhxGpEJWOCx4MAW/xeh1KtHBGi9VPDTk0lpHy3Jlcqxckt51HQ
    7O9rPgot8ZXNkAdZxVFr+Ojg8pcNJq0994N7RJaCnYgytSTAbVw/Ua3mBaKZLfccS9CZK4
    2BQb0eewh3dZVaU2kNMIqg5B1DOp6oXqbuQb9hcOTuOZiclMkamF+7IVR40Hw7axHTx6Yh
    kSaWohfyTYvBt8dKOg9g1UcUR7JrjcZJ9ZWHRQKkufFanv6XvCs2cb5PCcgQxKbQLPNQq4
    6zbu0OJgjUbZdx2Nd4FHeWPn+AYw6kX3yebJdDgkdSgiOHfDhaU+s9MLDitZvveEfNB/1Q
    bWBwf7kEfZqESE3+zKcrfBArBqeBF6xxqvHcswKTP4+bVwvZbURcya3ojLQ6Vswg2VVgc0
    wlbEccwifvaO/RWLoC/mMJd9ydcxitIAixkJXxlRS4DCiayvjB5NiyWgpwjNBSWrR5gESK
    RUWiGrtBefe19Y3PsaCJDSKoUUT9jO6LYFpRSGcDkqslKl1hWaOnVasrWC1g
X-ME-Proxy: <xmx:T-4PayCBvbBOgKUBLGgLrBnaaZxVKDVOiMJWffOZXxE3fcWZhha-yg>
    <xmx:T-4Pa6zqpiO6Bk6YCg7aDm2QzXKZahcyxQBy2YaUeYah8jx0CbFtFg>
    <xmx:T-4Pa-tqQUI0AYbA-v7PJY9RnkcFp3sUv-yH2lf1wf5mFw8PQA2vDQ>
    <xmx:T-4Pax_SIuSgF46nD9sYV3yv_5MuGjYtRc9q_07glYW9DVYopOuc0g>
    <xmx:VO4Pax-S1TkaV7sbXIjqzrG_2tEuVlhaO1M4IVpe65kpoDDST74L1vZH>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 2634E32A0099; Wed,  2 Dec 2026 05:09:12 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AmQDFjAsjG6s
Date: Wed, 02 Dec 2026 11:08:41 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <e7760992-dafb-47f6-8220-dea42bd7157c@app.fastmail.com>
In-Reply-To: <20261202023920.595207-4-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-4-jthoughton@google.com>
Subject: Re: [PATCH v2 03/12] bpf: Fail sleepable user copy helpers when current->mm is
 NULL
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 7963618000E
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: e15t585ge5du3dxkxbwidaru9rs66t3p
X-HE-Tag: 1796206182-808249
X-HE-Meta: U2FsdGVkX1+L9RNtY7pW2VFq1+L0JRWT6TGXT5JCu3sTWLw6a9DnW6vVrctVV68tUhr1DFPFKpgDp+0YHvDL7sOTV653nv9XPCniEq0+i69+d8wunClGj6ja+bKqGVQy1S8aPB16RkrfrmcHAc+nr2J1qMAdtX9Uyqz8jljl1ymrFRofoW/b/IcF1qFTPpRmJyT+JkNBOkIRxnjO0xneQXbml2Ud+eJCZ6IMks42Ci8cIe+HyutQ36+JG6YWBbammUYhnTV6ktRMrnQ5muNwua/DFNz3YrLaMJKnuLRLCWo0SN1gLGMsrYDUuXeDD/Yj5q9YksoKubFAsQGc3jv6MbIGZpia8q+63KqkbdKcCae273p5whbdJOVE2/QymHHoN2JqT7J80JwItwZQOAX8eTuzjJLN4RGS4j1fMq01lJ7fUHtZKP51xE1GeClRC+GaX1B8xcK+qQMxC/IbyzARw3Y8gynIToIG7EFz3DI8Ejdg4BnsY0UXVk8VR7wKGNG93Mrut/waQhDkkjnrpAQgI57taBLS4cgouL/YZ2xgNRNfeAPsOoQuD/s9+ixxpaKAVH7VQdFpxsVU0AbF5WDnD2UnGQnoJAqLfEumSgKx300ur5T/RrES8H4mTQG/8Vj467aDak995XRyhdHnhWhpPxGJNG5HWl1CIAu328hbnyTnDKjMFn7HUBtIXoCEDJi552KUVvl3Bh70GuZEqTlUpl572akQscb4AMg9jdqEPEZSLm7qHywBHr+ac83meG210B7L7VYDK38gA5qGL/WPmQXrL0G6iYSzE77Ne0NPdGxQf8dtrgmxUcP92/L1ZLipPNrXAo3kwGxHYHVTZT+o5jP/m8q7jJw4nvcEGrtmSEPs6pp4iVEZdvbY1BAwFNVOencTTFsM+AumGvXqyiyfY5uzNRtL71suixaM+/c3vs0S55fmxYmdZ4e8utAaCABFZ6cy3ZYwYR5OUzDspvX
 eym4UKpX
 tyaOyinqABu1KwspLaf0HOBg81lLg4C6j89wTtx1kjlroyytdRcb96rTKb7ylHVOdy0m95F6W5bSPGIHZpzRW54MlEapCArOWaFOrTjh+GfTWrQBmAJC0D0Z2Ls8bKRPWFVcxTAs5vEsxvuGvPnVAOwWhtfGAVqA02mCtHc0afwdiWPohV0iXf5HqumCbRJJSUisjI2nTfKcvBWSbLNrP6fXCJDUbYaJO0ehbrTy7YtYKrA2vkLOrQG6Z+PqHvYNknIRurYJSDd/M52y4AxgKpniXpywKPJYNg22Jac7fyltd0oDiIrhX1Vzowks+7pQmxHhB9j44VxK17wJnOq7JJU2CEo9zQOaDi6yGyej6swbEkr0DfG83bRciW5q+dkE6QQuH1K2PycBjHvPoDku8ElSXC0WS0LtaCVviySRZMAdRjdGLQ24kYl0BsyemzI6dm5+m0kDWBWC4IhzzHw+5VLilKpbdegeB93r67TLrCxrHQZimmWC7ELkXE2JnXpQYU9rO
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> Sleepable BPF programs can run on behalf of a kernel thread, or of a
> task that has already gone through exit_mm(). For example, bpf_wq
> callbacks always run from a kworker, bpf_task_work callbacks queued late
> enough run from exit_task_work(), lsm.s programs may be attached to
> hooks reached from kernel threads or from exit_task_work() (e.g.
> bpf_lsm_inode_free_security() when the final __fput() of an unlinked
> file runs from delayed_fput() or from exit_task_work(), or
> bpf_lsm_bprm_check_security() during a usermode helper's
> kernel_execve()), and fentry.s programs may be attached to
> error-injectable functions called from kernel threads (e.g.
> btrfs_should_cancel_balance() from the btrfs-balance kthread).
>
> In such contexts, bpf_copy_from_user(), bpf_copy_from_user_str() and
> bpf_copy_from_user{,_str}_dynptr() (when reading from the current task)
> call copy_from_user() or strncpy_from_user() without an mm. That access
> does not reliably fail: the user half of the address space belongs to
> whatever mm happens to be lazily loaded, if any, so the program may read
> another task's memory.
>
> As there is no user memory to read from in this case, fail with -EFAULT
> without attempting the access.
>
> Fixes: 07be4c4a3e7a ("bpf: Add bpf_copy_from_user() helper.")
> Fixes: 65ab5ac4df01 ("bpf: Add bpf_copy_from_user_str kfunc")
> Fixes: a498ee7576de ("bpf: Implement dynptr copy kfuncs")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>

