Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EE26A606A332
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bakEi0Sr
Received: by kanga.kvack.org (Postfix)
	id C475E6B05B1; Sun, 20 Dec 2026 05:21:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BF6F76B05B2; Sun, 20 Dec 2026 05:21:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B0CFA6B05B3; Sun, 20 Dec 2026 05:21:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8958F6B05B1
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:21:44 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id F1EE740536
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:21:43 +0000 (UTC)
X-FDA: 85563970086.14.948408F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4F7FF140008
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:21:42 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bakEi0Sr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797762102;
	b=tBg/HxwFAUmiD2tp7sHXlt4eNNXJ2JjRfzNS5ckLvX7SS9jWB347USHnx6HrVVkNjTSpxW
	n9EhwNUHWFa6p0IAaYMXdLgMe9/7T4NwO4Z7EumypWvWpjpx2o8PLYYnZgcSBtmVGOCjFF
	VwOmBn7QHuPJCopdMlbuWaJev5r2Pm8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797762102;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mp6m9LdBQGQqsqwXPKNHZF2Pfw6CxuuXCmdwIHQTIdI=;
	b=1bGgm79XKrpnfw7fn3ncxca5bmIkgtiPCZwRORhB32KN1xzHSgV4D4QU9QZtVSvRcm1kiv
	nDzymKKeKYfjuQgirKZvjL15PCHoXUaRUV57TOi7pLMGk+EK5MRtvqwh700jZPuZthKtrY
	v3cjabo7F2yiKh168lmqIOa8zUSObsc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bakEi0Sr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CFB40611AB;
	Sun, 20 Dec 2026 10:21:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6433C1F000D9;
	Sun, 20 Dec 2026 10:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797762101;
	bh=mp6m9LdBQGQqsqwXPKNHZF2Pfw6CxuuXCmdwIHQTIdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bakEi0SrylymUjDw55gTuGAelePERpmku6CBdADi3jRqINujcw3KnlVSSgNPo95Kb
	 Ih45lHy/4QzgrBf/fuIxSTvYm+6TRc9twviP1wNdOdBg4+pKjbIBtv2TnoYOUWkwdp
	 7yLQDImP9VKsZZYS5cRdPNHO1p61O2gTVjdC464/JXTashT3f8Rww9ykOUAoPhrW2n
	 MB4H9KvkqRPC9P4r26SHj17pr4l/2vZ2WfSiJzpvzt6S20d7bX0MsRvQPUzK8ycbG7
	 DqL7vxl463lde5hOKP6QllaZ7CpRZInfbMV3OycQ+TU3juE1TuHehtMIbu5ubjASbq
	 Ki6pnqyNwLDMg==
Date: Sun, 20 Dec 2026 12:21:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Seke Kazuru <kazuruuni@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org,
	linux-mm@kvack.org, devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property
 name
Message-ID: <ayesLWYsZz_OB3H1@kernel.org>
References: <20261216102159.1434-1-kazuruuni@gmail.com>
 <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
 <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 4F7FF140008
X-Stat-Signature: 8zgi96hhh5wzkg7zyzn4aw4cxq5bcwzk
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797762102-451886
X-HE-Meta: U2FsdGVkX19EgkMKoa0Tm8esGXfv+T6n2Vc4o1UPjUzttEVCvv1FN4MJXxoH3Kyn5Tr0Nzl3ooEEptEBX3IBYMQtOZJlZ18LzU0Do7EC6S1CUHheNgijwPEOeAXvQBBXKh6b2QWgAOUPklp6otoddHYRi1V+dhyA8vBGFQ/b4m6v8n6juJPgSwDTyr7lSiSZLgYW+taxurJYSVFPbw2l6c7wW0kakvFKPNHlNNRI3c0bG4+2T6vV1cSUk01NJwCNVRPLYG8WhPKMJE03kbOMltACZ9WyHW5DoI87WBvqddNL8BdozF1Euq9DkrdoLfN38AR5bhZsi9KkUxaJMgcGpKLnlsHEbQb9STY97I614f4XKAtFYTfOItztPKueIK6RqeVX+XFYtd3Ins6r+/sJnN2Xf+6Q4J2pck07E965j0JfvD+nxx+SLdKdGavgsCT5LYTuEoWv11C2B2tcQReiK7lHk4imv6lqXF+ZxvNncKftqyflAhvy5mdfUDLG+Nox6c0qfqaWsnSw0/c1NcEBf8OglAvmRjF/Vk6ehfnEInXu/EBRAaN+46y9nz1cY0R63S1zKH+pcpf896R9SJkxIBjVeYX/2mXv5MCDoli2osGkbBX92IMkgErMlejIWnPKGaBxcpcWtRWcAfy2GcoU0MfiQvwsEmGhvNr4axVap97vCfekVX5Uwbao335ToOSzFFspkeEyAAK0z5zSiZ4rl69YKGC3RK6NCCFMTnsWnWZFp4UTcJmpsD6RWjwvsZ+3uMpyIPIvtgnoD++1wCOya0QPwXz5qg7uZLVOsQiFuGaoWbjVm2iKM0sHCEIiiMCyo0e6hkkSFT/wskQGOgckAWPExwlK2iTFVeVHvAt1o6qwjWzj22ZwLNw8ujzoQ65uhqmKU7Nw65Fg6aTR7DHx6PydWygMozb/4pg5L4BWFhUHqRvXB3GK7DMo8dZGbE1f+xa+WWmnjSA9JQVl0Zl
 DiUms3OL
 ItNL78P9L2qIURW8QpuMGVq0lTraFAoi6JB+U/r/lntkXC6978zUbXHwJ27SW5e6niOA0YZumrZ/O0uBeDnJFM0voL2LNhB6lh/KP49iNUEF/akfa2zll7twtTBfRLyOU1x9nwumB1VJuSRdd9UPKxxi7uyIEftRLZNmV+qNWTbNBp8Jb2MbQOPgloS/O4X+Vww4eFQvZI5fYnpkFYfonS7D+/SJtAJXs7iR+/NMMCiY8VKBK+Ph4UKk/5Q0Z5Kohe0P8z0j7bq2JFLjAK0j0QuJzKw2JbLcUL3rBT82nN96Ip209hj5RlHA6ZfIZZA0kdu1HnIea8IINYTrMxKsEZFLwmRgHOVWvLJNWBXNU+LaOjXy1Z+zZduCtaojXMd2qsnVby2cZBRTs5UOp7rCEjU3wa+82kP+M87KT9NZmweSWSdSJ6+urGeMHBrvN4Gdqq6F/WrBrNmdMbQ3+bJ0OWFlELWDaqlTTDyDKA5RIybq5HtR0/XUAtBhoswpRs2QCB4qZW0uyAHZf5eLy0odYsxS6VwFXG/0lMI/A0z0JbeXgeuU=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Sat, Dec 19, 2026 at 12:28:57PM +0200, Seke Kazuru wrote:
> Hi Rob,
> 
> Thanks for the reply.
 
Please don't top-post on the Linux kernel mailing lists.

> No. I do not know of production users, and I missed that part of the
> review. Could you point me to it?

https://lore.kernel.org/kexec/20260811162642.3504565-1-pratyush@kernel.org/ 

> What I would still raise is that the failure is silent. The new kernel
> finds linux,kho-fdt, does not find the range, and returns from
> early_init_dt_check_kho() with no message, so the preserved state is
> gone and nothing in the log says why. When the KHO compatible strings
> differ, KHO does say so ("handover FDT ... is incompatible") and
> disables revival.
> 
> If compatibility is not wanted, would a v2 that keeps the new name and
> only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
> acceptable?

The renaming series should have bumped compatibility string, that's the
only fix required.
 
> Thanks,
> Seke
> 
> On Thu, Dec 17, 2026 at 5:02 PM Rob Herring <robh@kernel.org> wrote:
> >
> > On Wed, Dec 16, 2026 at 4:22 AM Seke Kazuru <kazuruuni@gmail.com> wrote:
> > >
> > > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > > renamed the /chosen property that carries the KHO boot memory range,
> > > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > > together, so a kernel only finds the range when the previous kernel
> > > uses the same name.
> > >
> > > The property is part of the handover between two different kernels.
> > > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > > returns without calling kho_populate(). The new kernel then boots as
> > > if from a cold boot, and the preserved state is lost without a
> > > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > > The KHO and LUO compatible strings are equal in both kernels, so
> > > nothing refuses the pair. x86 is not affected, since it passes the
> > > range in setup_data.
> > >
> > > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > > both places, with a comment so that the name is not changed again. The
> > > rest of the rename stays.
> > >
> > > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > > luo_kexec_simple: with this patch the preserved session is retrieved
> > > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > > direction retrieves it.
> > >
> > > The fault was found with a cross-version live update test harness
> > > written for an ongoing study. The harness, this patch and its
> > > changelog were prepared with an AI coding assistant (Claude Code,
> > > Anthropic) and reviewed by the submitter.
> >
> > The incompatibility was discussed during review of the rename and it
> > was a conscious decision that compatibility was not needed. Are you
> > saying that was wrong and there's real users in production?
> >
> > Rob

-- 
Sincerely yours,
Mike.

