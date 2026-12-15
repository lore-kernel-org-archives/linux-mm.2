Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 99865606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 19:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=jpE6PVe7
Received: by kanga.kvack.org (Postfix)
	id BA1C46B05B7; Tue, 15 Dec 2026 14:13:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B782E6B05B8; Tue, 15 Dec 2026 14:13:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AB6216B05B9; Tue, 15 Dec 2026 14:13:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4BC346B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:13:31 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 97B23A0A52
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:13:30 +0000 (UTC)
X-FDA: 85547166180.13.B455FBD
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf27.hostedemail.com (Postfix) with ESMTP id CC9AB40009
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 19:13:28 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=jpE6PVe7;
	spf=pass (imf27.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797362009;
	b=jjaGMsKl/r6r7HmDMVf7hKcHoVLkwxQjchCSdyFgiNs5cOPl6O4jXUELxHO2HWk/uzZUck
	jGCuif1FCcepYxTOjMBmM/ak+FVQNpYf8qhocoDWuEsEt10zIroiT6pfxQCCy4QUosQ3+M
	Pw8PL/hTmsFmIx7MfT5THHohrVc7bCk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797362009;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8NRE/HsRfxbvXDO5rn3UvgarUahNwicaID+ukkox3B8=;
	b=Kj8M5HaHL0UN8CVyg7JIh+H66tG7cbrt5tkZZFD7ay4CPHUy+W1rhNDF+l16e3/GYpFbPA
	eQlsnvx/hi5WCmR+43suJyMkuLGMd+aRks1GN2PffXvgk3sYPdIvTtiHtEUt0tvq50lchf
	vD3LxWfB9BhOU/fm8d9Fgvj/WGBeWYo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=jpE6PVe7;
	spf=pass (imf27.hostedemail.com: domain of ssengar@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=ssengar@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 2067920B716C; Tue, 15 Dec 2026 11:13:21 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2067920B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797362001;
	bh=8NRE/HsRfxbvXDO5rn3UvgarUahNwicaID+ukkox3B8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=jpE6PVe7Uuur6Iqt3vsQeKeBynXd/9L2PnKL87XzC2pxVRvwRicwof1vBcOpXA0HQ
	 yyq5LYPYVduRWwSsmd2yLrFcDKRTDagkd2TiomNGoXh2UUu/94d9KCPEtT0F8EDAkI
	 ZCHMtudWl1mnONuZVD+Oqk5a2NEcf35hWnaNe8Rw=
Date: Tue, 15 Dec 2026 11:13:21 -0800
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
Subject: Re: [PATCH v2 4/8] x86/cacheinfo, mtrr: Skip stop_machine rendezvous
 in cache_ap_online() when MTRRs match
Message-ID: <ayGRUUBYSMetB4LM@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261019011446.834487-1-pasha.tatashin@soleen.com>
 <20261019011446.834487-5-pasha.tatashin@soleen.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="s80DGtgJQ10uoz9g"
Content-Disposition: inline
In-Reply-To: <20261019011446.834487-5-pasha.tatashin@soleen.com>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: CC9AB40009
X-Rspam-User:
X-Stat-Signature: 14rs3u5whdpt7o193zx6sfs6378szgy4
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797362008-477209
X-HE-Meta: U2FsdGVkX19QDmgUHRQNpwBEbDpTLquciIkT2tuQQvAQa0uw0OfhFdODD+bKL1EH+fC82E196sId0k8am2gRgjCGbUVWb5TxlALdmy3iWy3mO68FNDgCsgTQRoYDPyMIVlkBU4RTg2tVcRGREEjOMZORQDP6wd95aYVB+MFzMSHp8PHx4YxHW/Uh5GSIDKlXByz/86nOhcikcoeQbX1oCR4iOTCr4ZR/+CN9TeGZK2f5LU42UkA+Jvwjb+5rytIZjyrFGm0PaWth4j9CpTXCBjUONvX8YO4DCPtnKoKWYnv3s+UaQFlpXiHVegtktkFAzNkVpHdO8mCNSscT8nX2GRUynI+zi66mUJIklFuVJdE5286qSCShKxIDKYIZ3sksw4+Q0FvPktDPzwWKWEDLf7NqI1uml3lX9PmjO68SEj/uBLwWhaWeFn5XPsRHKslXrifhMv5307Gj+brznHv5yzMlcnodL3vZ1UfFqLru+2zH/uxEOoRX3HAsuVMjjXLa97X1lP7FXFOnvKq6xDEaQk2tYOLCjPTiVxmzfqx48ygiaHCwGujCpvQdl8Ioy+2TAoXFP1j5LKAl9TktthwZlnxJyPHU9i9OIK1VI6PZBRaJjE1WpD3cYVrV6zt/SGPMiQCKPvRSK7L6GOGFkoLjPSDAgQDZEhzBRznBc8T/nGI9Jg2Fg6YdDdQ2v5LqnXNkWrZSEtiPMWylcv4I0bKlxq+JVoqZgEuq93MwV8FMNYdrcXTHhXYvhJ/0zDo6VlD9aNMWFb2BhG4E6eAADb2Mq6oj7TL86V565hxQdQuCjo93O/dizpfm/I6rYMIglFCxtdQkDDXBGIOU0A287sqQxMYnpHK+sv1D5Ls/mtwzsyzdY+FkoZhD8aCKU7YkaS4kVGITZ1vmcJI6MpBub70ERoT/ebMmoJBomEU4W0nSim5I2j1IjZENaV4s2P4O4naHRqXDjlgKN7ElNZ9o60/
 19xFJhif
 c+jP7PE7LhKfShUwNzeIrxeW6NPMf4U8LO+a3EZzJgX99r3/v8kTYosL4rY8d7yYG/cL5EvR/BShldlasrHptnu30sw0Apao9t5ZT8oU/2OcJKAakY+rsBRFZRM97OCFjE6K/H29ViRvYBKIJ+GFfxWPxKxFyPvmeNkVnp1x7BRSfs7lkhH20yfxA9UwOTvAbzi8teyrxUWAEy6fDTeVWMIPIwkjqnJDHN5pN969bESm3pu8nKSwbpe8og9k7DEdY/IgefwH6+clNpZV5kjYr6dlVUSp7ju6fdvfu3iciHD0o9AaZCAXCLdK3FcZZLUgsqm7Nt/SvjE4JHWlkfdVBzxsj/ZBE1db9a0bCdRXQrBI6KOlbqpy0fuSpBFEX5tXJMUg4txhRxtFCQMUmpryJsfhkLSvwWNLt3rYw7OxuRE1A+VlLFoI2WdXgrZT6X8yBKPN1Zn4gmgvZe9/IhSwrZK6cY6AYG8jYcFsz3tjuHOL0aoS84USDxpwTKuuafAn5lkk/kYPSxDAGl8i6T/LUmsDp9A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--s80DGtgJQ10uoz9g
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Oct 18, 2026 at 09:14:42PM -0400, Pasha Tatashin wrote:
> During initial boot (cache_aps_init()) and across warm CPU offline/online
> cycles, the AP's hardware MTRR MSRs have already been programmed to match
> the saved mtrr_state. Stopping all online CPUs in stop_machine (and
> flushing caches on the AP) when the AP's MTRRs already match mtrr_state
> is unnecessary.

The same check can help at boot as well. Once all the CPUs are up,
cache_aps_init() stops them all with stop_machine(), and each CPU sets
up its MTRRs and PAT again in cache_cpu_init(). That takes
cache_disable_lock, so the CPUs do it one at a time, and each one may
flush its caches while the others wait. With 640 vCPUs that adds up to
about 50 ms.

Since the MTRRs normally match already, all the CPUs can instead check
them at the same time with mtrr_generic_state_matches() from this patch
and just set up their PAT. The stop_machine() rendezvous is then only
needed if a CPU doesn't match. Something like this on top of your
patch:

--- a/arch/x86/kernel/cpu/cacheinfo.c
+++ b/arch/x86/kernel/cpu/cacheinfo.c
@@ -802,15 +802,41 @@ static int cache_ap_offline(unsigned int cpu)
 	return 0;
 }
=20
+static void cache_check_mtrrs(void *info)
+{
+	atomic_t *mismatch =3D info;
+
+	if ((memory_caching_control & CACHE_MTRR) &&
+	    !mtrr_generic_state_matches()) {
+		atomic_inc(mismatch);
+		return;
+	}
+
+	if (memory_caching_control & CACHE_PAT)
+		pat_cpu_init();
+}
+
 /*
  * Delayed cache initialization for all AP's
  */
 void cache_aps_init(void)
 {
+	atomic_t mismatch =3D ATOMIC_INIT(0);
+
 	if (!memory_caching_control || !get_cache_aps_delayed_init())
 		return;
=20
-	stop_machine(cache_rendezvous_handler, NULL, cpu_online_mask);
+	/*
+	 * The firmware normally sets up the same MTRRs on all CPUs, so they
+	 * already match mtrr_state, which was read from the boot CPU. Check
+	 * all CPUs at the same time, and only stop them all if one of them
+	 * differs: cache_cpu_init() runs on one CPU after the other and
+	 * flushes the caches, which adds up with many CPUs.
+	 */
+	on_each_cpu(cache_check_mtrrs, &mismatch, 1);
+	if (atomic_read(&mismatch))
+		stop_machine(cache_rendezvous_handler, NULL, cpu_online_mask);
+
 	set_cache_aps_delayed_init(false);
 }
=20

On a Hyper-V guest with 640 vCPUs (AMD EPYC 9965), smp_init() goes
=66rom 837 ms to 780 ms with this on top of your patch (mean of 3 boots
each). The boot logs show no new warnings, and after boot the PAT and
the MTRRs read back the same on all 640 CPUs as without the change.
If you think it fits your series, feel free to fold it in. Otherwise I
can post it on top once yours is in.

- Saurabh

--s80DGtgJQ10uoz9g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCayGRTAAKCRBbHLbp+maJ
pnJJAP49ac6nQXs6MAa3/anR7zqn3JY4P18xO3qZLYAFLVy9YQEAtJ1cNOnlMU1s
7OlNeNwj5ZyEYNuWa186PZjC4/KU4gk=
=KdfD
-----END PGP SIGNATURE-----

--s80DGtgJQ10uoz9g--

