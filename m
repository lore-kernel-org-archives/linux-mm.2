Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 27556606A69A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:45:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GNB4NZu8
Received: by kanga.kvack.org (Postfix)
	id E4A946B05B5; Wed,  9 Dec 2026 21:45:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DFABB6B05B9; Wed,  9 Dec 2026 21:45:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CE85A6B05C2; Wed,  9 Dec 2026 21:45:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 65FF66B05B5
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:45:53 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E9522C05EC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:45:52 +0000 (UTC)
X-FDA: 85526533344.27.9D0D501
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 5336440005
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:45:51 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GNB4NZu8;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796870751;
	b=j3RH2OYhr8AgnKoSX5QoaF7gAjamTqeJFnoe9HGZphU6m3fZZtBbo93z7WNhJSUGSrHPPY
	oSPLRS7wkPpuQu/gM/5epomVAa+/GebQckDXdGQ6AofrYKkEDFIEOuR2SaHmM0wTf2A96s
	/zKUmTNoVE8pbAsclmHnUKpvA/fuMvE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796870751;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xQ8FstTeUk62PCxeGa/i2APCOUEWqdPUxUh1QfMhoOc=;
	b=fL0VWa3A3vSeK9DVdtvyK16Zp8mWXX3ktWOra9XIFDldd2xrwA2+oikP27Nstjo4nps1/7
	gX4JIc17aBPa8wEu0TMntEYqcIxnN1kJMpPTeJqSxoQXx2hGJ//sGkHFBjWyYCN6SYMItW
	V5hFOcDFmvIfJ44fF8mvLu9+/e28LKg=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GNB4NZu8;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 92FEA6206B;
	Thu, 10 Dec 2026 02:45:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9A241F00A04;
	Thu, 10 Dec 2026 02:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796870750;
	bh=xQ8FstTeUk62PCxeGa/i2APCOUEWqdPUxUh1QfMhoOc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GNB4NZu8zZ4y9Xbc7PQfRxjSXEsp8kA+sx+Tb532n6iQA4Jfi39AMgUzrKsnO8xqP
	 iBc5W/isjVq2cQCGhEYx6yRX9LyXu+980kvd1A2GZrWMbbWXTvphYhDHJufA0SYYSq
	 FOwESo4RhKTwCeu2GyDnswBZLapnpF+hEkI0SLCsXI7UPZq/MaPAcbhwZULXZFNBtK
	 krYe4el2pvjHBVQDa15FPxsLiGBR7sWQLmoM+eQo5MrMU4k+nvuMoOxjvk2Gkn3/gk
	 na1xNvUmNRA/zZFOL97W8562gb3VTT1QWfBCIKj9MnXjWBq4ee0zMqp2VaslfHkTFn
	 wiIMZ1rl0jKJQ==
Message-ID: <sashiko-outbox-260003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] selftests: cgroup: stop sending uninitialized stack
 memory in tcp_server()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfu Li" <hongfu.li@linux.dev>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Roman Gushchin" <roman.gushchin@linux.dev>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Muchun Song" <muchun.song@linux.dev>, "Tejun
 Heo" <tj@kernel.org>, =?utf-8?b?TWljaGFsIEtvdXRuw70=?= <mkoutny@suse.com>, "Shuah
 Khan" <shuah@kernel.org>, "Mike Rapoport" <rppt@linux.vnet.ibm.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Haifeng Xu" <haifeng.xu@shopee.com>
Cc: linux-mm@kvack.org, "Hongfu Li" <lihongfu@kylinos.cn>
In-Reply-To: <20261210-for-selftests-cgroup-v1-2-b433dc24dcbe@kylinos.cn>
References: <20261210-for-selftests-cgroup-v1-0-b433dc24dcbe@kylinos.cn>
 <20261210-for-selftests-cgroup-v1-2-b433dc24dcbe@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:45:49 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 5336440005
X-Stat-Signature: fdgos58zin1mqphi96iog1new15jiy8c
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796870751-829453
X-HE-Meta: U2FsdGVkX19Q9nEUpfgT/vDjX3ETNtx4WkytyGUcEvQUwBx4w7tBSVkHvinkQiwH+yjd3sA1oimSQiRbBpt/9rPjWX8cMXhot7lkrKJvr/1LDlfwC0MS2tcdNWCVsUL6Bn70KvDPRyD4dIvlAXrYzdbR0QI9CaxYGEl4vscB1pE3jSS1MrKfvg3zOD245Gdfm91w+jWzM6yQLVOJ2IXJRVYpZibTYWkTc+ug64jjXptbRI1s0OAmD1+yMb3J3clBW23ynqqjdZlMgWjWetodpIC5zWAWZmzgqJmp+ous9WDUSNzlzZzWnbN01FQws6zDYTNDqm59bwBCRkQireWtSM4e15v3Sx81ju0O5JHc3BEWSgabz9MmE27fCaHSSbHj2Gaw1B96z95UaPpb2LmdflDoSVxaeukI5Eqab4eooERVTe/Q9BB2unc/eJICbCCQrbB8SKKqtYKcmJgeHksaZmAhbos6TSDNL9AQpWS5F6m6AlYAbySVhYXp0u+6X96Wq6Mp6qn1WF/abSmdNJWaWeSLgYxomeKOlto9cyxyUHE1QD9YcokbvUbT1zlwRlx3E9+R3dVSZZG91HYzS+NU+PPUpH3yZog99rfyWDQWa8osZWxhAdBBfo71ce1SL2VFPc26D8CyDUOghIlI0Zpi6Jnl87DTABh+Y8fb5Vqp0DxS7eQMMCR/XVuWJoMS6JaY82YX1PfTv897waxAqaHAxAqdkITxc+BIFbuLGO/rGcFUEdqhuyjuz5Ba99NMc2pDG/8Ncu3edKSc7OKJWokBVD7gyJrsbVY5d/00twNgD2zR2NBm0ZUeQBtghPHc4o/uc9J2lPhqiAAEjQO3ldfxf62uTu8wQYGruEwsoJim7nMjQ+BwbkX3C2VUzlw53p3P1zLkv7/4U97K11IXa3uCFHcVJthTirf0MIU8zAuaZwS1RYITPmuR5q8fCYypGDz6/qAVcNdipgoRfILqebT
 1eB2Rb8Q
 fA+kc5SGeGU/VYaA2sB65rGayWGBZpKD+12U9VYCyTfFoK5k5SZHbNXXGLAx66zLY1uZmeEOiOfjMgf9mQoAuNsFWlHqUbsODdNYFXoOmv6+4LlWndHGLPJkJmzZiMeFYusGqTiZ3LoR3YVeqTILN5Dwe5trWBkSxKNxsCZg0DqpTsKafNRQqLtcAy0A9UVABLVDW/x/S0o0GeTFBEtqPM4Kx4p4RkQYJ50WbLcTAUuW1OEY5EYP8FkDh8bsA4RmkYVxa53ATtFOn92PVjwTblLNNx44cEHamRBHtS61kdP5Saj8Qph5K0ETV15htKSEnA3jOfd2ZhX3GpMmOl00bfiQdozNTVvrpPI9JA6nKbm07dhq0Z1P1wJaGBQtakpe2DNjNWT3Yr1PN/vXEES+XvK0QT3ENkC9JhALKgDljuPpAKZL/KFm2peN81iL6913WWWVCr66PJxYHSPyiPeuHz3BLmpMU8Qa7c9iEd7XTaJkSmltOeFAV3xW+4y3hlo1BCRZt/n0TtGLMVMNdSZsH5NbYgW5ZR4/ChpVjhltt1HwJHpjSkZTWcZWtH7cVqdcSR3dRHYYDuIWnCgiyLSYz3CJUEkoE7kw+HmWcd0neuqJyWBBWr0H2BemX6PaZANGWXmo7B7ue7jg9xZE7nxBXDaXOmMsQ3/CJuAGNch388mpM83lGii294IVXeUaXy0cOlU+K8mCJoGY/dL4TxX71cEEF7uarrEEFhyoMwRCueYh26m+6Fk9PTNHdbfZRKKMa76ZIkO3aYREvXL16yfbJ6M81leBZFvhsR9ROguPnTwLDQ2Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/cgroup: static const buffer in tcp_server() placed
  in .rodata
--

commit 947d4b696be551995d327501f3256f685f9a1fd0
Author: Hongfu Li <lihongfu@kylinos.cn>

selftests: cgroup: stop sending uninitialized stack memory in tcp_server()

This commit changes the 1 MiB write buffer in tcp_server() from an
uninitialized stack array to a zero-initialized static const array.

> diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/tes=
ting/selftests/cgroup/test_memcontrol.c
> index e91bd6f452a1d..d1619b25c1165 100644
> --- a/tools/testing/selftests/cgroup/test_memcontrol.c
> +++ b/tools/testing/selftests/cgroup/test_memcontrol.c
> @@ -1315,7 +1315,7 @@ static int tcp_server(const char *cgroup, void *arg)
> =20
>  	ret =3D -1;
>  	for (;;) {
> -		uint8_t buf[0x100000];
> +		static const uint8_t buf[0x100000];
> =20
>  		if (write(client_sk, buf, sizeof(buf)) <=3D 0) {
>  			if (errno =3D=3D ECONNRESET)

[Severity: Medium]
Does declaring buf as static const put the 1 MiB array in file-backed .roda=
ta
and break test_memcg_sock() on a cold page cache?

tcp_client() snapshots allocated before calling connect(), and tcp_server()
only touches buf afterward in write().  When those .rodata pages are not
already cached, faulting them in charges up to 1 MiB of file page cache to =
the
memcg without increasing the sock counter.

Passing values_close(current - allocated, sock, 10) with a 1 MiB discrepancy
requires sock to reach at least 4.5 MiB, above the 4 MiB default
sysctl_tcp_wmem[2] limit, causing test_memcg_sock() to fail.

This also bloats the test_memcontrol binary on disk by 1 MiB of zeros.
Dropping const puts buf in .bss instead, avoiding the binary bloat and lett=
ing
read faults map the shared zero page without charging the memcg.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-for-selfte=
sts-cgroup-v1-0-b433dc24dcbe@kylinos.cn?part=3D2

