Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4A63606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 05:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VEwFcKEt
Received: by kanga.kvack.org (Postfix)
	id 7ADDC6B05B4; Thu,  3 Dec 2026 00:41:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 784A26B05B5; Thu,  3 Dec 2026 00:41:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 674626B05B6; Thu,  3 Dec 2026 00:41:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 40B486B05B4
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 00:41:01 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1DE351C3D69
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:41:00 +0000 (UTC)
X-FDA: 85501573080.05.F15443F
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
	by imf17.hostedemail.com (Postfix) with ESMTP id 6EAC640007
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:40:57 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=VEwFcKEt;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf17.hostedemail.com: domain of lkp@intel.com designates 192.198.163.12 as permitted sender) smtp.mailfrom=lkp@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796276458;
	b=NOI68vWQ7h1/SGieAVZxVz22X5s0i1zuyfIBGwKP1Da54EDBVpcHQHwPpXoliqlYkqv/qr
	gAyxPiKUQb4UioEn1icT7sjF5x2iKz6Qg+8KgxuQeP6TSN3xQwu6/jOnPOeP2zFKqOe2/K
	C/Kn6UTrGZx3Hrp51KU/ODQch4jQRLg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796276458;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Aj5G5138CdwjK58F2gVL8b6k96nSXIUPBRUOw+JBedI=;
	b=yG7kDn09KEze1mWjKOhT0/bZmdUM1QHpTNDGwUA4PYrzT5QGb5YYJr2qsvB+zkgBzd+65r
	8YcSWvvONazDg7+WQMFNiVSSe9mPm6sHqlqQBkrY7yjjmuQZTp3h+2ydeuLBKdZmS6CCjK
	exbeVVkQVWbSYkk8Ix8APbC2ZKEufZM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=VEwFcKEt;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf17.hostedemail.com: domain of lkp@intel.com designates 192.198.163.12 as permitted sender) smtp.mailfrom=lkp@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796276457; x=1827812457;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=Aj5G5138CdwjK58F2gVL8b6k96nSXIUPBRUOw+JBedI=;
  b=VEwFcKEt6dsgLM6NgBFMkBrnWWmcoA5rwuwYPGWbpe1NAPJnB2kNDHzy
   Cj1dhkzQW9PYQ3uolbRavVBsdro/1aeSntr5uOfv9ckY+fePfSMsmaJ56
   78raFrILfofrl3IGo0bX0ZJCkJ/2KnRhSYjV/COqvScZbzOXH3e+06s5x
   z8mWIpQe8tW6jaX/SA2bER/0yuhq/K3ye61kLzcCXTvdV8TJyp8x59EpQ
   SITZM44i+ROG6ViVn0fIDHeftPuvmHdYZ68BE0bnFn2uCIXfoE/gXNDPT
   tBiZlJYZ9Y+WgkSxnd/pkddr3h2t/Cyt4uoLj0w9/L9RAYeG8a1tU2x4i
   Q==;
X-CSE-ConnectionGUID: hGMimQZ7R8q2hUj8DaLRmQ==
X-CSE-MsgGUID: mBmFOPTUR+uKsZOcQKiuEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5125369"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5125369"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 21:40:56 -0800
X-CSE-ConnectionGUID: 0aeAeJyNRKunZmI8Uk1G/w==
X-CSE-MsgGUID: Yx7TLNlZRv2w3/t4PbEgXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="15469558"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 02 Dec 2026 21:40:49 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYzYk-00000001gzd-1QAx;
	Thu, 03 Dec 2026 05:40:46 +0000
Date: Thu, 3 Dec 2026 13:40:28 +0800
From: kernel test robot <lkp@intel.com>
To: Ben Gardon <bgardon@google.com>, Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	JP Kobryn <jp.kobryn@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	David Rientjes <rientjes@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Josh Don <joshdon@google.com>,
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>,
	Chuyi Zhou <zhouchuyi@bytedance.com>,
	Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com,
	bpf@vger.kernel.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 02/17] mm, bpf: introduce BPF OOM struct ops
Message-ID: <20261203132803.GZKi3lWU-lkp@intel.com>
References: <20261202210415.517651-3-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202210415.517651-3-bgardon@google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 6EAC640007
X-Stat-Signature: um454efap65f5y6qgebw4gqo8fxba7rq
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796276457-296592
X-HE-Meta: U2FsdGVkX1/4qntyxXh6d02wcX3lRcNMy+g5wQhFXUz+U45EYdpRtYCWGsiL3NH+OGmn/S28z3QYzzELNOzoKpHRV2fXURLO6G6u1G/U0r28z6C+vvsEyV/4nehiAbK87p1+eXjDw5WZgODKT0xNAhkctqwcsIhiGgO7rMm+WG6Vz5LwSsjlPFfyimU1Bu7SrN9JLaWcAxIH/dGKAkYTwEvrgIHYXd6zif1efXvnKn7OGcpxDrlwsKyzyBhcbMJ1vLbwNb4VNeSYlB2i8rLFMsQ7kkdb/2AJ3ApjBpsC8ukp+R/vD7GETMEX5Yfg48dVRDMAcjvUNr9aMFqQFWtjRYDvg9cn7YZocVy0fIILFCFsqCWtqXYj0xCji92R+cVjlBcAYPBSS6J5FUQgkxfwouEGaF16VIGp10C1qC7kLsSR7632kNdCS9UupyZA1JSWM9rC1lEuItuVBHKmpuoUnt8e7UYA4TfANwJkUc4+0vH4xNIyuh3J4dm1+rB+YuW3m7ZRl+u7xwSiPoxLWShWcrHWsjic/tWv2BT66H7QuML9sE9lEA+FeUtPrDHSCPsbaHfeuQP4ZfS/RQ4OEBjnt7RvbJ9DKUB6TWMSCaqjqbbm70FLKwQpvLAX+iSFiGlSyRXPDBos5hF9u76P/d0aEDzHQeBCXJW6AnE/QF+fElZbBIpxA7ZjCqiwruDRjO09T+hgcHCkHPiE4A4J0wyLvFkxOD+nniVZL9ObU/U1+UkV/0K5vjXVCnG+S5CkdAurpOatDMoR9ZA9T+YN6dgxx0G0kcqarbDb3o1FCYh4bb0GHVo8HcYRggkqhGJUlYVt4yr7leuRZWr3xTU4ediwtzdwJbMdzJ2mEj2nl53giI9Q4wwCNv/wKnpHLcE62NF3fBsKg+3vQW640mA+jt1DhveqK1L3jjLewMjhfw7orEFoKW0hgk2QgxRbuJsK4kSbFfAPnXr/gmZ83MB98W3
 Apa19X5w
 aZ2KFBtIHc193qJ054aAyBHmpLDNZtGy+dDphBxtkclR3tgo1NLiVe1F+NCVLYBGtputoDW1W5CoF2LulutVMULhgneLJrBW49jkR2WsRMaaGuprzGP5qFayJG6KCpFwS6Oy79KZSexwY/M5+37IhO0Rf+ojlgoS4Pg5bqnYwxkvd/BzvKzSqJr3j/umrhmZEdl44ioyBU5cqXTcFxe/MbvCbHJycbT9S23F8UlMCt5mtHfD9dEzf050k2kW6+Ic1Ca0TjEJq0onXOxX79HspLCaBxTkzLFi8NfoBHhDbqEP6XtCS8y0ttcEYVbdSGX2KhQ0whBGOHI2u9JnokCnvk/scIM/9Gs+8XIWcHKhMVA4r4xEmzEstl6uSs0If4/wf28d4AEOr0H1jh20qPRSwGLgyzRfZoz6zpV4Gme2jVl8M2dGyqFe+k3p2nQpJfmL1cMpmO06kJ91YeoKoRcPRnDmoQ5OLxCpxj3iyvOfj0KFl7xvJtxRagAYpn/uLRqIVqTtpVXpjxi4iz7juYa4ZA9JZ+A20jF8Qxr/EvS8i5XIgEWnOx1oPaOU2DhCz1vjw3gQor9A3rwe+zSYjsc+doUm6Uewed4+4sIVt1IGkcNfss2MOsF9MxlJKfvN9u8gOYQAQ8dTZ4osXLVxgW4XkAarCwfP+0QDUTEKVuFa9HlTgnNo=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

kernel test robot noticed the following build warnings:

[auto build test WARNING on bpf-next/master]
[also build test WARNING on bpf/master linus/master v7.4-rc5 next-20261202]
[cannot apply to akpm-mm/mm-everything bpf-next/net]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Ben-Gardon/bpf-mark-struct-oom_control-s-memcg-field-as-TRUSTED_OR_NULL/20261202-130351
base:   https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf-next.git master
patch link:    https://lore.kernel.org/r/20261202210415.517651-3-bgardon%40google.com
patch subject: [PATCH bpf-next v4 02/17] mm, bpf: introduce BPF OOM struct ops
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261203/20261203132803.GZKi3lWU-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203132803.GZKi3lWU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203132803.GZKi3lWU-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/bpf-cgroup.h:5,
                    from mm/bpf_oom.c:8:
   mm/bpf_oom.c: In function 'bpf_oom_struct_ops_init':
>> include/linux/bpf.h:2505:50: warning: statement with no effect [-Wunused-value]
    2505 | #define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
         |                                                  ^~~~~~~~~~~~~~~~
   mm/bpf_oom.c:185:16: note: in expansion of macro 'register_bpf_struct_ops'
     185 |         return register_bpf_struct_ops(&bpf_oom_bpf_ops, bpf_oom_ops);
         |                ^~~~~~~~~~~~~~~~~~~~~~~


vim +2505 include/linux/bpf.h

c196906d50e360d Hou Tao          2021-10-25  2495  
c196906d50e360d Hou Tao          2021-10-25  2496  int bpf_struct_ops_test_run(struct bpf_prog *prog, const union bpf_attr *kattr,
c196906d50e360d Hou Tao          2021-10-25  2497  			    union bpf_attr __user *uattr);
c196906d50e360d Hou Tao          2021-10-25  2498  #endif
f6be98d19985411 Kui-Feng Lee     2024-01-19  2499  int bpf_struct_ops_desc_init(struct bpf_struct_ops_desc *st_ops_desc,
f6be98d19985411 Kui-Feng Lee     2024-01-19  2500  			     struct btf *btf,
f6be98d19985411 Kui-Feng Lee     2024-01-19  2501  			     struct bpf_verifier_log *log);
1338b93346587a2 Kui-Feng Lee     2024-01-19  2502  void bpf_map_struct_ops_info_fill(struct bpf_map_info *info, struct bpf_map *map);
1611603537a4b88 Kui-Feng Lee     2024-02-08  2503  void bpf_struct_ops_desc_release(struct bpf_struct_ops_desc *st_ops_desc);
27ae7997a66174c Martin KaFai Lau 2020-01-08  2504  #else
f6be98d19985411 Kui-Feng Lee     2024-01-19 @2505  #define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
85d33df357b6346 Martin KaFai Lau 2020-01-08  2506  static inline bool bpf_try_module_get(const void *data, struct module *owner)
85d33df357b6346 Martin KaFai Lau 2020-01-08  2507  {
85d33df357b6346 Martin KaFai Lau 2020-01-08  2508  	return try_module_get(owner);
85d33df357b6346 Martin KaFai Lau 2020-01-08  2509  }
85d33df357b6346 Martin KaFai Lau 2020-01-08  2510  static inline void bpf_module_put(const void *data, struct module *owner)
85d33df357b6346 Martin KaFai Lau 2020-01-08  2511  {
85d33df357b6346 Martin KaFai Lau 2020-01-08  2512  	module_put(owner);
85d33df357b6346 Martin KaFai Lau 2020-01-08  2513  }
e42ac14180554fa Martin KaFai Lau 2024-07-22  2514  static inline int bpf_struct_ops_supported(const struct bpf_struct_ops *st_ops, u32 moff)
e42ac14180554fa Martin KaFai Lau 2024-07-22  2515  {
e42ac14180554fa Martin KaFai Lau 2024-07-22  2516  	return -ENOTSUPP;
e42ac14180554fa Martin KaFai Lau 2024-07-22  2517  }
85d33df357b6346 Martin KaFai Lau 2020-01-08  2518  static inline int bpf_struct_ops_map_sys_lookup_elem(struct bpf_map *map,
85d33df357b6346 Martin KaFai Lau 2020-01-08  2519  						     void *key,
85d33df357b6346 Martin KaFai Lau 2020-01-08  2520  						     void *value)
85d33df357b6346 Martin KaFai Lau 2020-01-08  2521  {
85d33df357b6346 Martin KaFai Lau 2020-01-08  2522  	return -EINVAL;
85d33df357b6346 Martin KaFai Lau 2020-01-08  2523  }
466ae6570ce8140 Siddharth Nayyar 2026-12-01  2524  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

