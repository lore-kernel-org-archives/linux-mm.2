Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12CCF606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 15:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACzqOB6b
Received: by kanga.kvack.org (Postfix)
	id CE8E36B05ED; Thu, 10 Dec 2026 10:43:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C98DD6B07E2; Thu, 10 Dec 2026 10:43:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BAEE66B07FE; Thu, 10 Dec 2026 10:43:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 517966B07E2
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 10:43:22 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id D5DB212074D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:43:21 +0000 (UTC)
X-FDA: 85528492602.26.66EA921
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id 2A839C0009
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 15:43:19 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ACzqOB6b;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796917400;
	b=EQaUP0pXiKxc7dkVGVS53tw6GI/iO3h1aiCwrFnCjtpbkOQ/6acpvKibpHbdnuYRftTXgj
	A0C3UDmTiRBzXymabzw7doChuzhdijfEKCpbXbaUhuPEntDeIvGZ/IXr5sjenE3CPru4Z1
	Bh5A4WGao4X+x0oyhr5+7tMOtXFZjLM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796917400;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A6+57wjjrsMnef7rAPJGarSSo+MQtOiv0o+LrSuNlXk=;
	b=5g2wUsYiXfTa8SfRgjywgwSWDQ+bae9rEdQx8wO2Dzt/bhftv0ktiBF/baQVvKacupqzFB
	ufhz7hHxjyx3TSUj59DmS+sOJKIJSkFwKuZpEqH4W06Yqk9UY94IErSIuzAxsl6Ig9r361
	Y4Kf6C0rRRMe1Ivhi9Y30jPFqpF/yj4=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ACzqOB6b;
	spf=pass (imf22.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5FA91408FA;
	Thu, 10 Dec 2026 15:43:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95841F00936;
	Thu, 10 Dec 2026 15:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917399;
	bh=A6+57wjjrsMnef7rAPJGarSSo+MQtOiv0o+LrSuNlXk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ACzqOB6bGxGvlh+Mngcori4cNsCNS9M8vm3o0TMIyrIPMra45SZh2WZPqr6e8kbpb
	 N1DLG8T+5gJ/J6Nzmu8g8CwM+QXZa0Mg5SvcV6+eXbzjhZpCXauVXWBQ3BuY4MP62e
	 YFEgqo18zVEdg7Ts+um2fL9HphAvQwXbtLFOVJ51W6uE+mDeMKoA/jVDODS08wbvN+
	 QVe3HNqlLEnkWpjAyL1F6hJfmpz4nufGBwit4ssbeAhdDzNkRDLkpOaW7+tTaRONu5
	 YCIc0IA0pJMVbZvmOvjqwPPZCDmt0vYiZnOtsvlRE1aXmIusjwy22bxid3Kf/g54yQ
	 cL2d/ebttmwEA==
Date: Thu, 10 Dec 2026 17:43:10 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: Andrea Righi <arighi@nvidia.com>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <axrIjrijO8GiamSI@kernel.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axl4ShrTL0u6GhJg@gpd4>
 <20261210212707.G974e@cchengyang.duckdns.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210212707.G974e@cchengyang.duckdns.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 2A839C0009
X-Rspamd-Server: rspam03
X-Stat-Signature: mrfheh5pfy5d7zo38nt7r9jdth7inamm
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796917399-592887
X-HE-Meta: U2FsdGVkX18RqqNHqBQ7kcmf2IlXVynVcyidODbg4x0R+hRiG6D9+/7jDqOh8VsHLpPuuORj4yWJsj8+3FIYfhpWEyQ+43Rs9U37/d75eN5YgKzmuDdcwrNBhAjaMSYZZWwBG4Isurrt6iHgMYkfuOGccz9we85LZtHpU841UcPRL085mBKaxJluwBUQB5HOCPMohnNLEEXwC8NrwmW5VIRhrYs8pFEd8o5F1hhiRIcAsEm/Xly9frPoYEJktZ4o+l2v+hBKZz//T2v0CdahABh1Y6jC5lY6jcDSlbtQGZzuEi/+tCQ3T2czYnChgKbpt65C35yhXeXVcI3CYBIIiq7YjaqlLe1YwWSIplji0GCzsrXcaVFHSXTcfZbbTTo06wjKoF75H91SRGxrZ9XHAfHjtkOWVD7l4lGuDCBJOg77YKCzBQqfLBDOfhMrN+JWwaP1RLOPLl7ZYFEMPdCv7m3NB2AxmW8qDFnRpRDrDL048T3APHtlO06acUVxeKVIrjDZhbyp8sCbLnuQ0LmN9R9YtibVrHmNvtYoB3SwSZ6t4FtXEu8wsf8PCbRWF6rEEgcxGONpbgJRTUvX378je0brkm/jItgWPoPfjBHZ3ZSKXJT1+UpeWz5Dy20JoQdqpBbtT+CWAfu4nB2DteE5kmswC9oFJO9kF9/jtZUJLdURpgHJCJZq1hq+0wiTb/mvfvhO6z1fCiJr0x/7VNRPitHgCpwaBZQdGyLXVNnII0KZpFZhgevdc3mYn06cpcdxeXLhLLM3/kk53rHQ43kKjFl7ghrrLih6+Lce8V6cLI9YKc23o3idZCHAZBzvyj2Lvz0p9nOlgNK2VrmqzFmZwlaInDCBl7eFFe6c99h1oF088AsRXpAXoVAjwrKZ9C6VGn/Kazwjww3NKkmzaWDfwiWxdcMKcsEVuuE4gNmpaxp54mWUW/52W9bdxYs2kZzhQWrUyl/Zw+boaGDZmx9
 mBE8faY6
 vZman9oA6im8/Ge4VdNgHoAxmt9AnMuy0c8QJwGN2VwCIFCOlP6u1p/T1Odu0EujiZ92XbgwPmfR5p5DHPUMpChQMa/f6ILSS2lAX2B+eFqbQTVuxl1dMfcHUauKXRKoZY7wC0Y2eGxk8M7788A59EYbFMsbK6VCWBqYMG7iXPwVew8yRx7CjIa/K32dFjO+GXKeIQf7bw3aLcXiniJ+Ks/GDNVHwfVhok3UhRlajK2FKbQUkXSyeN9OS8lKFY6pD2WcqslCqUb0sDI++6aDPeYoPg8lqhxicWC8EUcXyVNP38Gfy9M0dcJK8wmjmqI4nb9r5l46lfo88OistEr/324AtX4w7eae/XXFbQyH0PgKpU3BGDLnn6rE//O4voC23/MFsM3Nmy3GF76bjzQOXplREGaTJ9jDg+CVykZRS64qO/iKiGuWefA8eBFnP07Pnukv2PJMom08JppDEfihRht9fYWrSjPukzNYDfXzaAOtUYQp6QSQmqu7WAKkeZAXXYq1yyMCE5Eq9SdNqsBGTDEPvtwzPQEy8Aq7rh55PdCmjiGc84QBUNArGHEdg7YS2RDlSSB0BePC5S5HU8mfUGW2ibOlhiv+MOHCeO4JW3JkpnRRSTdjz/2qK6xz2WwSgPCwBMAoYYz3BY1DUWkxY9iEZdGn2d9dEdNgrCorKsVFzvPzuqp+NkppfzofF7SxIGHLY
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Cheng-Yang,

On Thu, Dec 10, 2026 at 09:42:12PM +0800, Cheng-Yang Chou wrote:
> Hi Andrea,
> 
> On Wed, Dec 09, 2026 at 04:48:26PM +0100, Andrea Righi wrote:
> [...]
> > > > > Hi Andrea and Mike, any thoughs on this patch?
> 
> Oops, I meant "Andrew" here. Sorry for the confusion, and thanks for
> the review!
> 
> > > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > > 
> > > > fake-numa is a debug feature. Could be that the real problem is actually
> > > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > > >
> > > 
> > > I found this patch [0], which explains it right at the beginning:
> > > 
> > >   "Obvious question is why? Short answer - it can bring a significant
> > >   performance uplift on Raspberry Pi 5."
> > > 
> > > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > > which the firmware passes as well.
> > > 
> > > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> > 
> > Honestly, I'd drop this patch. The fake-node CPU masks expose the CPUs
> > local to each node's backing memory. With 1/2, node 1's CPU mask would
> > be empty on the Pi, so numactl --cpunodebind=1 would fail with EINVAL.
> > 
> 
> Yes, I also noted this in the v3 changelog [1]: binding tasks with
> "numactl --cpunodebind=N" no longer works.
> 
> I see your point, but I still don't understand why the emulated nodes
> should list those CPUs at all. For example, on the RPi 5 all eight
> nodes list CPUs 0-3, but cpu_to_node() returns 0 for every CPU. Doesn't
> that look strange?
> 
> This was added on purpose in commit c1c3443c9c5e ("x86, numa: Fake
> node-to-cpumask for NUMA emulation"), but the changelog only says it
> is necessary, not why.

We could ask David but I really doubt he remembers :)
 
> Or, Peter suggested removing fake NUMA on x86 [2], since QEMU can fake
> NUMA topologies in a more consistent way. Could we do the same on other
> architectures too? 

Yes, qemu supports NUMA on many architectures and it's emulation is more
accurate than fake-numa.

> The RPi 5 does seem to need it, though. I'm fine with dropping this
> patch, I'm just confused.

RPi 5 isn't really a NUMA machine and fake-numa is there as a workaround
for missing proper support for the memory controller capabilities.

I'm not familiar with RPi hardware and firmware, but probably you can
achieve what fake-numa does by defining NUMA nodes in DT, like Greg
suggested.

> [1] https://lore.kernel.org/all/20261209153749.15475-1-yphbchou0911@gmail.com/
> [2] https://lore.kernel.org/all/20261209154039.GV2883950@noisy.programming.kicks-ass.net/

-- 
Sincerely yours,
Mike.

