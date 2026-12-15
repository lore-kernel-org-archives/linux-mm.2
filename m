Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3681D606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:17:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bdERUo5V
Received: by kanga.kvack.org (Postfix)
	id 14C7E6B05B2; Tue, 15 Dec 2026 14:17:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 123A06B05BB; Tue, 15 Dec 2026 14:17:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05F756B05BC; Tue, 15 Dec 2026 14:17:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D8A046B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:17:57 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6FB3480695
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:17:57 +0000 (UTC)
X-FDA: 85547177394.02.04FEC93
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf20.hostedemail.com (Postfix) with ESMTP id C86BF1C0015
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:17:55 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=bdERUo5V;
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf20.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362276;
	b=K9phcXy4VLoy4JkrOnD0xpS+9+wGhfjc8eaMczJc7FYvbKVbblhHiMaj9nDxLQaUYApRPr
	LO/hoILIX/rhDG6Qzu6KlknpVaDHgUSvvNjtS3VLVooPj+3VA539y59lPSuHCC0g3iVeTs
	vX8qN4I84Ze6swn3vFZFfBvzLl0/Jms=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362275;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UJ02ZNgxlRZ+p+gh+GUzAmregZVhN/MgVzi99pLOExI=;
	b=ycOfizfE6P5fBCCy0bDrBaSPbXRLHbvdln0LUMkdj/NrUQzjdDP44ev6ENi0ir3vsXoHYX
	fj3F8Bj6qxXeXrx4Ig7HcwkSyPH1e9Ky3HhC/J49hISM8BOnFE7We5JjofswMq4n8S3pw+
	62aRkpLe2mqgXWE6+ViKLkJKtpQKoI4=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=bdERUo5V;
	dmarc=pass (policy=none) header.from=linux.microsoft.com;
	spf=pass (imf20.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 17C1320B716D; Tue, 15 Dec 2026 11:17:48 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 17C1320B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797362268;
	bh=UJ02ZNgxlRZ+p+gh+GUzAmregZVhN/MgVzi99pLOExI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bdERUo5V+Iy0HgMP3D9lSc8gaTRS6m8OTR99tocnjfqKxVpRnzYZFGO2QvTERH0ig
	 f3wityReVLkWRYTxpWc/5bZMlB1eVBLd23MV6bspASTjSoDLeA30O3a+kvCRyE7TTw
	 ZZnlYrvKVP0cBWwA9cTQ0HhUoZs39jEW0/zy6yyk=
Date: Tue, 15 Dec 2026 11:17:48 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: kees@kernel.org, rppt@kernel.org, juri.lelli@redhat.com,
	nik.borisov@suse.com, tglx@kernel.org, vschneid@redhat.com,
	kprateek.nayak@amd.com, vincent.guittot@linaro.org, bp@alien8.de,
	jpoimboe@kernel.org, cgroups@vger.kernel.org, tony.luck@intel.com,
	david@kernel.org, mingo@redhat.com, akpm@linux-foundation.org,
	linux-mm@kvack.org, seanjc@google.com, ljs@kernel.org,
	zhangguopeng@kylinos.cn, dietmar.eggemann@arm.com, mhocko@suse.com,
	vinicius.gomes@intel.com, vbabka@kernel.org,
	linux-kernel@vger.kernel.org, peterz@infradead.org,
	surenb@google.com, hpa@zytor.com, x86@kernel.org,
	dmatlack@google.com, tim.c.chen@linux.intel.com,
	kexec@lists.infradead.org, pratyush@kernel.org,
	dave.hansen@linux.intel.com, rostedt@goodmis.org,
	gmonaco@redhat.com, jgross@suse.com, mgorman@suse.de,
	graf@amazon.com, linux-edac@vger.kernel.org, liam@infradead.org,
	ridong.chen@linux.dev, blum@kernel.org, longman@redhat.com,
	bsegall@google.com, srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com
Subject: Re: [PATCH v2 0/8] x86, sched, mm: Speed up CPU hotplug on large
 systems
Message-ID: <ayGSXCel82tmLhd0@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="XbXIUWgv9NCHF7v8"
Content-Disposition: inline
In-Reply-To: <20261019011446.834487-1-pasha.tatashin@soleen.com>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: cn9k5kcfhpqwehtj86i5mwuxw8x33h98
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: C86BF1C0015
X-HE-Tag: 1797362275-917175
X-HE-Meta: U2FsdGVkX1/EMLEfWKqjp6MWBVq28ioYz6MEFM6JCwmi9V/CcbdG0cnwVFDCljpjtWeNDJNuVVAbaJQq3bo6s+mkiTkaVecNO6DixvSnNqMUrzSzITOS9Apoc2X9lRBvaGd+YASprkpvrGzz/iYqyveHZRntePiLk0yYM2qUr5R9tUNVAkso2FTKOMY5gdjMmiWReqy3VuKk73KQSwiURW32uyMVYlpK1uS1h4qnfdxAOQIF9fzUTvZWJOwEpLCcUrc6PiCeqZHFERdWq3rEbci6jP7UUqKaVJ98P61/MzqMPAiBNHfWr+7p3UeM51ti9ppyjBas5Gkxe4nIISDJI1IIL8uj9lqF3lvkZg+Y+4kBfxrXe2P7K7dWsgyfDSjP5xOY4F5AsEC56ETFNmOtjY0wsRaHWqEBfOq1TsuM3V7Y16vgAGj33SSpvtt1/4S8orILMGsfhbbAIgumAIUqr3NKz0dw6FxmRyRsJZYe07lfAGVjTUAHECQ0TNOCVyRDQUNn8QGWE+6NYn9xB7+rIS75OT4UJkHGo7gf/cw9nSTvJoPu4oUITa8gKYsJo2QJhSbsq/piggy9wXWLF6E6i+YEnN3zCAi/3ydLBLwyVn33KVznolzmfhq8FfIb/K5FzqtbJeBTnnMQ+v17kEbj5dH20XiFpyZe+B8lyH1falBTKax7DfhOoML/OoaTlgplBpOCuopGLjCdIkK/NY5G5kKwBR6x1zVsN1WoEfmegXseLjeOguaEMhYmEtsqvgtetbd5BavOmDxBkhPHwvnS/9V32vAhhi2/aAY+W7CVed5yzCJwAEHwwCOo0lSzg1G9Ov+pYTqzZNOQCPi22ZOKDzzO8HDdPLr43m99is6vKfkXfSrnxD6TKNfD/i/3YCi1zLOYDGNgcVWNN9zqeF+UpCmApHvLNK39T3NAeuqu0Zr+u8Qom8hVL3TJ7v/XeV5ccGZze+IW7n88KL9/L4o
 UHkmXkq8
 zXLy+BCazyRWcsQlfDH1jOO+pSvB3vZBw1R62O/9E0pZU7k0zmXAVSWxmgXamVoYw2HuaVTTeuN5VdrrsPaW4NdaRwef3R6rauJzwzuWmbo03FhXniL34ttF4UbyWRss7gro6ok6drT5rxAhU0/sVExMETw87wezHEyrt/7S1qtcJV0+saByh0BMt4aAsrVkvcGIjz3HOj6jjDbcpwU+L4GgnrNFgqUX8MrEC2hOinn7KvUF04fwNAFRZS4w6ziVdRNqoTHJpXf9btytOK5yy9v+iZOIcNhQshW8GUnOmIY13Vy06ujsvmHpCxVkbcfV2SjeDokMHzn1fVWMU3tlbguZgC3oM7CvHRbl1plYJufHrJMNrXLFfMC8f2S3mNQFRUx6jYmI35rx9C+wcfENOhRstHooozZYq5T8D70hut/xbmIHsylFSCxsGPS8vEzd9G5X4p0XcS5+aWG36R6V/k3lbZosPH/ZUdRDWTy+NOrZs5oX1+OpYR9yAoODK2Z2uZFvK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--XbXIUWgv9NCHF7v8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Sun, Oct 18, 2026 at 09:14:38PM -0400, Pasha Tatashin wrote:
> For live update we require a fast CPU online and offline capability.
> However, sequentially offlining and onlining all application processors
> on modern high-core-count x86 servers exposes a series of hardware and
> algorithmic bottlenecks across arch/x86, the scheduler topology builder,
> deadline bandwidth accounting, and vmstat.

The scheduler patches also help at boot, when sched_init_smp() builds
the sched domains for all CPUs. On a Hyper-V guest with 640 vCPUs (AMD
EPYC 9965, 10 NUMA nodes), patches 5-7 on top of a v7.3 based tree
take sched_init_smp() from 85 ms to 35 ms (mean of 3 boots each). The
boot logs show no new warnings. I didn't test CPU hotplug with them.

Tested-by: Saurabh Sengar <ssengar@linux.microsoft.com> # 5/8-7/8, boot

- Saurabh

--XbXIUWgv9NCHF7v8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCayGSWwAKCRBbHLbp+maJ
pkFnAPoDjHS4vOxds3Jcf++GYkuMPqeFQENBowzSp8ugdAY76wD+P+vfI6uKphVg
A/KX+HtoMrQx1k7+6C5zpw4/YJ5jDwM=
=ZQTt
-----END PGP SIGNATURE-----

--XbXIUWgv9NCHF7v8--

