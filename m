Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1187606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 17:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PFGgMjgm
Received: by kanga.kvack.org (Postfix)
	id BDF026B05BB; Mon, 30 Nov 2026 12:55:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B92666B05BC; Mon, 30 Nov 2026 12:55:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A56966B05BD; Mon, 30 Nov 2026 12:55:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 36E0F6B05BB
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 12:55:48 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id C730D80A85
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:55:47 +0000 (UTC)
X-FDA: 85492538334.20.26B4D6A
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	by imf05.hostedemail.com (Postfix) with ESMTP id 7AC73100008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:55:44 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=PFGgMjgm;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf05.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796061345;
	b=y8EwYjWj2lUASJC2vKweZAUAzr0tKTG8Stl2+EfjWPXZSJkaGulN7rIC0ipMOm86W7DlEC
	DdcB41QzUp+CKVYL3qMZFJ6kBGCkH6cXYRbQGFZ+nQtqoiH5Nc8f4NMzpTSWpYUSTjgEg2
	J3WB70XeWD/9yNtj3kszqRxntsAFA78=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796061345;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=l9w3IkGRE6QWDtVt2TOlld4XtELXHHkW2cSK3udSUXM=;
	b=ggLbMB4uFYKL3W0QoKJiL4iLkSGRdj+ENwJXZN/Opk/gmN283JfspaZZNqzZcNrdXEGAaL
	i81DcuDK13lSIIQeo/kHOi2ViwiMpBoIzX3d3x0EJWn5Q/kWAorQPZDitZDp03uA9RzFto
	Z8opAzDmVrPh4h7DZB8jodTdtP80BUY=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=PFGgMjgm;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf05.hostedemail.com: domain of dave.hansen@intel.com designates 198.175.65.17 as permitted sender) smtp.mailfrom=dave.hansen@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796061345; x=1827597345;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=l9w3IkGRE6QWDtVt2TOlld4XtELXHHkW2cSK3udSUXM=;
  b=PFGgMjgmo+4q0w21citopXxTfH4lvqxhzFgaGEoDOH3gn+QjRFdjJNbO
   f5zZ77v6yHi+lip2Am9IvGq8R/jHqGS0AHjwjzlkn38lrc9iWkfHgzUW2
   /9lb3G8s4mIDQ6Hfun4NCfFagc/xrvjoYKP9JvZAO8AaSnJE+xt/Gcs6u
   jNZPgOiCUzhF8nJlZY5e68NOxnywgEY+8PMyz1+dRo+XdUIhfIHeaqPa5
   9FcibRbqRAokNpGCLs/zm5eUcKlZlKxY3K2EpoKXj7Kzob/EdU/LDj6w9
   /Vf5uF+2DdPR0L2isiK7DSbQNkZkJ3yxKOb5HPfxeS+Q1NHitPu1vhUC8
   g==;
X-CSE-ConnectionGUID: OzmHcj/SSPSbeeFu5wcMjw==
X-CSE-MsgGUID: xq1ckgXJRpynZnGdEcPtpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4905372"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4905372"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:55:42 -0800
X-CSE-ConnectionGUID: vWDROGbfS3iFP1TAdDsscQ==
X-CSE-MsgGUID: WAkMmn2WR7SkZS1uochLOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13415455"
Received: from smithj1-mobl2.amr.corp.intel.com (HELO [10.125.110.215]) ([10.125.110.215])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 09:55:38 -0800
Message-ID: <75c1f916-5696-4ac2-8c47-5d44fa567e98@intel.com>
Date: Mon, 30 Nov 2026 09:55:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/10] x86: Quiesce text_poke() IPIs
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Valentin Schneider <vschneid@redhat.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, x86@kernel.org, Thomas Gleixner <tglx@linutronix.de>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Arnd Bergmann <arnd@arndb.de>, Frederic Weisbecker <frederic@kernel.org>,
 "Paul E. McKenney" <paulmck@kernel.org>, Jason Baron <jbaron@akamai.com>,
 Ard Biesheuvel <ardb@kernel.org>, Sami Tolvanen <samitolvanen@google.com>,
 "David S. Miller" <davem@davemloft.net>,
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
 Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett
 <josh@joshtriplett.org>, Boqun Feng <boqun.feng@gmail.com>,
 Uladzislau Rezki <urezki@gmail.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Mel Gorman <mgorman@suse.de>, Andrew Morton <akpm@linux-foundation.org>,
 Masahiro Yamada <masahiroy@kernel.org>, Han Shen <shenhan@google.com>,
 Rik van Riel <riel@surriel.com>, Jann Horn <jannh@google.com>,
 Dan Carpenter <dan.carpenter@linaro.org>, Oleg Nesterov <oleg@redhat.com>,
 Juri Lelli <juri.lelli@redhat.com>, Clark Williams <williams@redhat.com>,
 Tomas Glozar <tglozar@redhat.com>, Yair Podemsky <ypodemsk@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>, Daniel Wagner <dwagner@suse.de>,
 Petr Tesarik <ptesarik@suse.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 Dan Beimborn <Dan.Beimborn@qube-rt.com>,
 Pak Hung Vincent Chiu <pak-hung.chiu@qube-rt.com>
References: <20261127201221.434876-1-vschneid@redhat.com>
 <bd44c11f-6f2f-4b72-ad3f-a8a9af23c4c2@intel.com>
 <20261130124446.72136a89@gandalf.local.home>
From: Dave Hansen <dave.hansen@intel.com>
Content-Language: en-US
Autocrypt: addr=dave.hansen@intel.com; keydata=
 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
In-Reply-To: <20261130124446.72136a89@gandalf.local.home>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Stat-Signature: dz96k65outww6n656fr5q1rkh1h7yy6d
X-Rspamd-Queue-Id: 7AC73100008
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796061344-861500
X-HE-Meta: U2FsdGVkX18qECPrXUHkaaBm9JBQK4xmtjuDfZPek/PAVYXbDQY1lfIowaL7M6ZdDPi4afy5bmZCF7OmVUTTiS0zVJLXPMann13kGthB4kceIsRS4g1F18PnQK8EENj3gclJkoHNI9b/5t0zn7nYDblHdjAbULAhbBUYJ9ZQFHHsIhY1z9okDw5ZLXwQF7J8Hb5w/qbh1jWiCI1+UtruTX/HvKESibI5LvrAs6pGym5RJ+hYEoPxabXD/aMammXJxz41tjTld3chiODISPQOZkGpr25egDJUQ7xXdl7ujhicKehRAhSgkxROPJIKQF5n1ue5Rif8qJgsxZ3bx8M241CPXgaWQs+5yK1hKKcamAKVjYL83x7A761SDv76zwqhahdHGD1NBiNEAGC+PxUEFSaIzLtjLyPOfMVaKMg35xDMjeeifKMK34vjQy5JVDHc7v9eDLiHGlTIKBxvP+f04iSAVh8bFfJB5yB3mJ33tnJqIUhyxgV10ZSROkL1zWQDdQ+JmRzfaCgTI1lnPaPnv1p4LkdmTh04Ax0mpUVIIP+K+RMfN3hrLyzrrDBmPzspIahZ4xWCgeVE7u9Fj+ZH4FwrwIn9+Lo2uAds52K2hhx7tzrggLsPdvNxEClJ9CnRGnQDfUm2mdHdj+LHhp2NPPnmY64K3564FlK0Bmf6QdzZ/wsS8IsPH2XDlyJNGtBVBDS2430rNkM4olX2YCHkErkcRboTsftFQzC6mWcjMyWrgxN3QdRjQ2gyZSe+LNct1If5679OX/hpcf/3DXcmUt0t8ND04/gC2xBb1SnYhnPgg5W5Ip8/SDSdVsFne4+8vxppGbLi//MhPHtdKcegW+7wLo9kb/65xGQzyd8AJ85U+X3NtfDxNdHWeK/4xY0wHRV44R0ORxO5gif8Ub3HixxM1GFyjRvrLzc6rF18drY0ZP42e9YZlvrOUsdT1vyXgQuMtYEhpbfK1MVQPDN
 c4jV8FY9
 tNFoN2REEad6beRpsX0eVpU6jMPpKPUwTe+VRLHZaLweA35TY2aZSjPLhxrS3Gcf2zxq1xg+fWCO9C2bzgMqckssi3elwkzkbkNUJ95azy4xRC7SykAwkRqgoHmdxzyzBws2xMpbkyRZRicS/sLmVJVDrmhlTvXAkGMNMyJtiT/y2F3Ggbq1f9Em5oDPfQQIOn/wYqh5VOSQ1khIQqYFYsdv+Sv52ieKfcuyvlacmtOF7ZT6i3IBCSnuj0OIaWWV7Xr0/Yrt6gLFLoRYa3Nda8RyL6XelzrOkH/ejVqIAYn8e87SvQ/LdSrfpEXqoQ2u9c1n1Lw3fGJhyu9Krmdd3VmdmRDIJRNpsd9LFktUVCueqX+8wh7DqPFurHN+G+i1tuZdH5rXeWm/4ifF1myW26cr6d29OTkYTq13Ti0Vdu0s19J9GQWP/GnKxQPbYo86MHSy1itR3D2tKdMIxTWb6Ki7R4XM96joRii8MRe+S6MGjcnsZ5gsREdUqT3XAs7e6UB/P4XjoNAoxKIDQi0kJfW7V1qCdMZRKHOOFO6TkwWtdthGH3QmMwXe7P3mAEriRg9902AREaoDy8E0qvxqe7TYOaEi9aOUgNsqye2r7By3aeA+BKItZ6afJ2MZrEX7KrYoK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 09:44, Steven Rostedt wrote:
> On Mon, 30 Nov 2026 09:31:55 -0800  Dave Hansen <dave.hansen@intel.com> wrote:
>> On 11/27/26 12:12, Valentin Schneider wrote:
>>> So yeah, thoughts welcome here!  
>> My first thought is that it's not worth it. Want to skip text patching
>> IPIs? Get a Meltdown-free CPU.
> Hmm, how does that help?

I honestly don't mean to be dismissive about it. There are natural
limits to how far we're willing to push the kernel to achieve a given
goal. Think of the 4G/4G kernel patches [1] for example.

There were two ways to get 64GB of RAM on x86 in those days: Run the
4G/4G patches or get an x86_64 CPU. The upstream kernel path was "get an
x86_64 CPU".

So, how do we avoid text_poke() IPIs? There are two paths I see:

A. Get a Meltdown-free CPU.
   Pro: Simpler kernel maintenance forever
   Con: Lots of otherwise-fine CPUs can't avoid the IPIs
B. Merge something like this series
   Pro: Old CPUs are free of text_poke() IPIs
   Con: A harder to maintain kernel forever

So, how does it help to just throw out all the old CPUs? It makes
maintaining this chunk of the kernel easier forever.

1. https://lwn.net/Articles/39283/

