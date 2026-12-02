Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 48A03606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=k2XFz0c0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bZgOWKPd
Received: by kanga.kvack.org (Postfix)
	id 6B7DE6B0675; Wed,  2 Dec 2026 05:14:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 68F8C6B067F; Wed,  2 Dec 2026 05:14:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57E386B068C; Wed,  2 Dec 2026 05:14:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 26C256B0675
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:14:43 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8425780229
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:14:41 +0000 (UTC)
X-FDA: 85498633962.10.8408067
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5DC3340009
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:14:39 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=k2XFz0c0;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="b ZgOWKP";
	spf=pass (imf27.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.139 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796206479;
	b=fUkLTkgiuXgo9MJRXmv4EuEyuDp9Acmo49HUoVSHSn0wt8vCD78Fn5XV6KIQ5cVIDohbYl
	p4yxhKu+stR9on3x0xMGirU98VnLs5GzObfo5gdjTka0zd0KiToskKWzom9/v2NgUXB6cK
	j2Kde+RmZTXTj3FVPgnJTdLo4G/6Py0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206479;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=;
	b=shvGdpnaZONP5E0FW6A1G+vOqSJLo4N5vi7tcvGbuXd6QBmz7jDNjDkSp6T/r514/RSMt1
	LSO/2NusqXiFUy4hE0D8RkNbN2t9d57rg2aaf8azIsuxEFMoXL4yaQhehobhPBtnyolVQy
	PtGAkNoWRovuLJLAW2ztbEaesBklobU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=arndb.de header.s=fm3 header.b=k2XFz0c0;
	dkim=pass header.d=messagingengine.com header.s=fm3 header.b="b ZgOWKP";
	spf=pass (imf27.hostedemail.com: domain of arnd@arndb.de designates 202.12.124.139 as permitted sender) smtp.mailfrom=arnd@arndb.de;
	dmarc=pass (policy=none) header.from=arndb.de
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 8B6DE13002E9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:14:38 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:14:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206461;
	 x=1796213661; bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=; b=
	k2XFz0c0Y9yPb4Nb97PKIIUj/QJqqZb9+gtRz5ypPd9C4w6ahQpfNGKMyqJ1AcHN
	MJow+97sruxEl5h9o5VJ1Qd3ONUiQhFVLSolxcA3ZpivWVUMhcgLHzXhCouj8l7/
	OOuar4b4J9gaEOYntuVxMc5//vXtwduYCw9Vtm6IctYXTjVYVWzAIExavIEJn0rl
	O+U6LD3XQNVjWqjL8DmKooBJZTRXvY+ysjgmms/k6tH37QePMghJzWjSMf6JJ7QY
	gi5FEaTWWZFg0ZH5MbyHtFDjLnVb8u2C2sopek0EQo7cNo2KqAMrCsW8Y/26w6HK
	BySZqlUSuyzWUxk+PHVCGw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206461; x=
	1796213661; bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=; b=b
	ZgOWKPdmEBR6FUX3s6yxiMgsCywL/vyp2VZ9ZfwME87mEgo+y5G0aVXhbp52Hfl1
	3dH8Ca21ZF10GyUqZ+iXHsbVhk13H07WUZG/CiHPV2vtP/oApaoNbrAmGXy63IQN
	uQOl/RXgSBMyigvbNHQiALbX7uu2aP1Mzj1lLLhtUIYhIDu3YT47Qvp36mMmNxTc
	i8CmQRDCKPHD5v3k4A20POFOReBlkqXFhZk9QMX6JmnsSDNdQw9B7pP9ORJX8QZB
	8pXEr2hCLqVXvpeRaKUIIWYBWl9vycdJTiJ4RS7OaoFhWL/inXXBLxqO5GjJ/zo8
	bOplNeLyXI9jknHWa7ZFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206461; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+; rt=PGxpbnV4LW1tQGt2YWNrLm9yZz4=;
	s=fm3:rsa-sha256:fGJg7XXWg+7fTRVyIn4vQoXqQTEsW9vkRp8HTQhqXIStlEz
	dR8boEogGkofDEgDlETw0O7R0gyxQVB4afGwJfM7KYyg3Lq0Y6u57CAruLC+0Hqn
	HR6MmsQnzNOyDu021BMzGUyxdxzSf/uJc+8GmfH7Ka47LTmTZLUaqOloh5tUvFwc
	A2fe1NUBMgI1Yg7pVLYOJJ1XKcK6XKPqr0aw0PQE3x6/3INkTBOsXLBg31T0LZ88
	IdjRumpLfMWR8ca1J3+Q6Fl4daOHVn37+7XisyEQnzp6UwZ9XLrEuUuX7zywfVWT
	n7cQhhAvQmdgGlZxh8NZ46qkbmUerktutrP+CJQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4KpaSy2/iodt+y/d7EMvOEEDqySHIY+J58iMjnsg8Nc=:vS+Z7fIpqmfOj4TA66pIPFcvS1yf26/lGiDxD7RKgJ8=;
X-ME-Sender: <xms:cO8Pa_ozdqXopgN44zaUxqfOtJmBLVs_JsRJDjefuz09tcd2LidNJQ>
    <xme:cO8Pa0eRDTh_DTQXL8-MEr91zSfQBZbPkvarIi-Lw9Yx9kZ9B233WSybUI9Wejm9A
    5K3s883BozxxkR6Ep0LFlsZk3caWCRZNcRmEL7q7cHuHtKIfjNYFngM>
X-ME-Proxy-Cause: dmFkZTERGTMJQGctYk8j+JN/q13HAUX55r4Owc3e4+4QjHv44jV9X8JDSgLzRfohX/Nz4+
    dn9c+XFNjOPnFzygunxlsfAPEm8OTkRxBJAUx64WQ2rQzxG71VuWLHDpjxKXTsPOCqQ4ra
    yRbQZuafKYUu5GXB/xuz9QC77n6J/Xrm35Ut+BiyzgdW69kItJOzhRsWih7A9spVmJEVbm
    IL9OPs3qVdYUQ4eak5Gp87P7Ktp8Q9wEgLZJXjOP4Z2H8SAQ5rssnmazKTh+fhel5qCzUD
    e/I+VAw5s+qU6FKiKBR/yYkCQ9iG/1lxeIOxqbrWW7A1jTafdYXqD6J1cZVNnjpVOYVVV/
    STArJUfEg3yyw/9znAFdPYgZOPl9hU3z6rcjUhaPuob9wUqUpAk65AvalP1KSh0rGtGwfb
    HIe3uoM7nN2nmXgi6Vvv389GF/3DtPLFOylQrdOkxtc3aLvhZbI8Bt0WnHu/6Ix7ujrj6a
    3xOfQT2wmC5v8saHY6Um3UybiDzSLB/ALCEeqGOtvwhqhZ7JIPr8SB7zU8cOe2jg77aapx
    tDXtcaFqWo28j4orQOASmkxWr5dICFi6QcRQAgdkkA6AZPCCtluEf0Q3QCbLQuX56KvotO
    LA1Jcvv7muJSAX+4Z/8r9Rs45QYezCOqoW+gRRd1F2NNOnVIU2xauvRzA70g
X-ME-Proxy: <xmx:eO8Pa617vs35Lug0fYU6LItF9XOAS3tUe8gKdAVSYCC2DUKYVUmRAg>
    <xmx:eO8Pa7VGKJ47zl9dFmDBMYfdJXkWtt-99swi_RoBY1cvoxmEb7sj6A>
    <xmx:eO8Pa8CwUUpJWDg6abPmPI70fmvnF_OAl4G_fnU-W6AHTilh8VweAw>
    <xmx:eO8Pa9DrKQiBWNChWtLdN4LUXw0CXL0M-Ckg58kM2fkKmOZXOwc6Ew>
    <xmx:fe8Pa2nhW9lmTgytIhyOtTHGkWjzv_JAvyerMADVxpgvcLNfrlH4xW9p>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B94E832A0099; Wed,  2 Dec 2026 05:14:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: Ar1eZHMG_OgJ
Date: Wed, 02 Dec 2026 11:13:27 +0100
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
Message-Id: <9bde8682-9327-4ef4-9824-9264bdf95d9a@app.fastmail.com>
In-Reply-To: <20261202023920.595207-8-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 5DC3340009
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: jtkj899xbey1g6jgyeok5aamiyrsicy1
X-HE-Tag: 1796206479-436022
X-HE-Meta: U2FsdGVkX1/nIQOvGRvG77jvxknIh2sawl96Ko9DUbrC5a4XXMkfAjcBw7krtmizAtr/+wl/xXPXBctE970Uanrazk6QKcnfHvE2p+X72WG1zvZjl0+oTB8GlKNnwvD7PTJNX82FYld6AqnItKA3jyjROR9DUyypuaBqmEW5RCSNu+ZsHVEw/RRueegFNJnapEa4+BYJWtLqBu/h3ypLFlAU9slY50u2iqXre0H3HdnQUZ3rdn4yUtWDe2bTP2KxrvCkyZklLsMQJ2DY0V6aAnoxq3qtdkgaGDCoVeD8QFG9XSm4a7JQSi5CeiNEcmLuj+VNwIMwUcUUESPggylrN/uXH9OL0YCPsaxEBZbeD+iJvHh8vf/3yftLkx5SI3GtmVFWZyuOCUicypMsgiRg4+1sblJrw4Fumm521kNjtPoXQ00kun9Mst/5jgonoYpWA6lU4kto19GFDA1oc6Y0NIytJ4qR+lCFcRLE5E1qDriFme0B9NJdL2s1p4YoYb0ihuKio9H+lkO4cLj+RWFdZlXaSB4c//wk5eqLca18MsNtVOnA2qUcpEbf6wQB2zfIVHg5tI0/zhgW1k0XkRnGQLCAVGfcYY7g595KAJHA7A78pjIOgiUBWXD3Ache3k7xsuupArn/AiznbIhMLuZuVHVgXXiaUGcN4nqfIAL4MrbQFsbJiKsr2/VOVfyfsNNPhkMqLNd2qeQW86JISsygq5O5E7nRBTa4Jh73OJLg3gbIGezgfZ8cEsBxYZwXYh8wpdY5GrdueLU9hvGf7WcryFGFqViM6Iuyq7SA7g2wwgMtWVMCc6qBGuHyeHeSGlm7iUIoRrv79t8OvH4MsXDVSjdjFV0m5sDALYRTzN3kFd8fgSmiD0cm4vsYJnBx3WVM751TcnKJspp8J/Sd+k2kjS3gqoL8/WsKhUqZta3VuFQb/mXj4lMDF5C5MJLJIgul1ut6w50V9rw9Rmsra4Z
 jSvmYF4N
 jOK8uZ8ODzdHLzdkVhQRdvowa4wy7gWOXj+sr9SJc4KklH/UFsePxHIKHluDn6i+HTR/V6QzuYmXowuDM7Ri1j+9rYj5S63/UXBxXHCWbZLWuYDbRkD81nluepDexywOzXkGml+YiadCVTIY+zZgJCAU6HaLAu4VpXcRjZnuapYpD3Wfm5i7TuxO2/wjYdn1Lude3AptzELwxUYjiaQBmsg1qJhCzICYSmx9xZsCT2HZKuiX6CLReasSe5u5yA52GPsPNxM5AJ5jU+tuDo1S3YesJg34O1QM6lNTYRuSoLcFZynvesjonSk2EwXzl8F63aLSDth2bfiyBC6ysxZzb70vvdhNjZ60QxWCZQIqrQaSNr3oYByd8zBhwJdPhxko7rdENVrDVZV3DGEGixJtbdtntoc3USHJMv8M6AGvBX7VKCml6AZmEdnKR4AKvKKBMtoT5wgoC34qUqt81BIGWeQ+apeUR/USUfbl575uyU906LV7Ye7+7HsBUjK5MUv8ydJ5bR1j6fyJpMuG2kix6cRkzHIeYv+0gqIgXTp6qsNT4PqGP5Yq0duI+lzZU3Lke1GITfsLJ07xIMT0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> Probe events (kprobe, eprobe and fprobe events) fetching user memory,
> event filters on user space strings (filter_pred_pchar_user()) and
> synthetic events with user space string fields can fire in any context,
> including kernel threads and tasks that have already gone through
> exit_mm(). There is no user memory to access there, so these accesses
> should simply fail.
>
> They currently call the user nofault helpers regardless. Without an mm,
> those don't reliably fail: the user half of the address space belongs
> to whatever mm happens to be lazily loaded, if any, so the event may
> record another task's memory.
>
> Check for a NULL current->mm before these accesses, and fail as if the
> access had faulted.
>
> A NULL mm here isn't a kernel bug, as these events don't choose the
> context they fire in, so this also keeps them from triggering the
> warning that a later patch in this series adds to the uaccess helpers.
>
> Each of these has read user memory without checking for an mm since it
> was added: user memory fetches in probe events in commit e65f7ae7f4da
> ("tracing/probe: Support user-space dereference") and commit
> 88903c464321 ("tracing/probe: Add ustring type for user-space string"),
> user space strings in event filters in commit 77360f9bbc7e ("tracing:
> Add test for user space strings when filtering on string pointers"),
> and user space strings in synthetic events in commit 0934ae9977c2
> ("tracing: Fix reading strings from synthetic events").
>
> Fixes: e65f7ae7f4da ("tracing/probe: Support user-space dereference")
> Fixes: 88903c464321 ("tracing/probe: Add ustring type for user-space 
> string")
> Fixes: 77360f9bbc7e ("tracing: Add test for user space strings when 
> filtering on string pointers")
> Fixes: 0934ae9977c2 ("tracing: Fix reading strings from synthetic 
> events")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>

